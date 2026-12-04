"""Static validation for the Indonesian locale added to Pocket Heroes DTP."""
from pathlib import Path
import re
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
GAME = ROOT / "pocket-heroes-decompiled"
STRING_DIR = GAME / "assets/public/config/string"
KEY_OFFSET = 0x62AE70
KEY_LENGTH = 19


def decode_locale(path: Path) -> ET.Element:
    library = (GAME / "lib/armeabi/libgame.so").read_bytes()
    key = library[KEY_OFFSET : KEY_OFFSET + KEY_LENGTH]
    if len(key) != KEY_LENGTH:
        raise AssertionError("Localization key could not be read")
    data = bytearray(path.read_bytes())
    key_index = 0
    for index in range(len(data)):
        data[index] ^= key[key_index]
        key_index += 1
        if key_index == KEY_LENGTH:
            key_index = 8
    return ET.fromstring(bytes(data).lstrip(b"\xef\xbb\xbf"))


class IndonesianLocaleTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.source = decode_locale(STRING_DIR / "us.xml")
        cls.indonesian = decode_locale(STRING_DIR / "cn.xml")

    def test_xml_section_structure_is_preserved(self):
        source_sections = [(node.tag, len(node)) for node in self.source]
        locale_sections = [(node.tag, len(node)) for node in self.indonesian]
        self.assertEqual(source_sections, locale_sections)

    def test_all_global_strings_have_translation_entries(self):
        source_global = self.source.find("global")
        locale_global = self.indonesian.find("global")
        self.assertEqual(len(source_global), 378)
        self.assertEqual(len(locale_global), 378)
        self.assertEqual(
            sum(1 for node in source_global if isinstance(node.tag, str)), 378
        )

    def test_story_dialogue_is_localized(self):
        source_nodes = self.source.find("storyline")
        locale_nodes = self.indonesian.find("storyline")
        self.assertEqual(len(source_nodes), 203)
        self.assertTrue(
            all(a.text != b.text for a, b in zip(source_nodes, locale_nodes))
        )

    def test_runtime_placeholders_are_preserved(self):
        placeholder = re.compile(r"%[A-Za-z0-9]+")
        for source_section, locale_section in zip(self.source, self.indonesian):
            for original, translated in zip(source_section, locale_section):
                if original.text != translated.text:
                    self.assertEqual(
                        placeholder.findall(original.text or ""),
                        placeholder.findall(translated.text or ""),
                        msg=f"Placeholder mismatch in {source_section.tag}: {original.attrib}",
                    )

    COMBAT_SECTIONS = (
        "tips",
        "activeskillname",
        "passiveskillname",
        "superioractivename",
        "gearname",
        "card_name",
        "skill",
    )

    @staticmethod
    def _leaves(section):
        return [n for n in section.iter() if len(n) == 0 and (n.text or "").strip()]

    def test_combat_text_is_localized(self):
        """Nama/deskripsi skill, perlengkapan, kartu, dan tips wajib berbahasa Indonesia."""
        for name in self.COMBAT_SECTIONS:
            source = self._leaves(self.source.find(name))
            locale = self._leaves(self.indonesian.find(name))
            self.assertEqual(len(source), len(locale), msg=name)
            changed = sum(1 for a, b in zip(source, locale) if a.text != b.text)
            # Sisanya hanya nama diri (Falchion, Ragnarok, Excalibur 2.0, dll.)
            # dan slot cadangan "bucunzai" yang tidak dipakai game.
            unused = sum(1 for a in source if (a.text or "").strip() == "bucunzai")
            self.assertGreaterEqual(
                changed / max(1, len(source) - unused), 0.93,
                msg=f"Terlalu banyak teks {name} masih berbahasa Inggris",
            )

    def test_no_english_function_words_in_combat_text(self):
        english = re.compile(
            r"\b(the|your|and|with|of|enemy|enemies|damage|attack|heal|healing|"
            r"seconds|chance|casting|rate|passive|spell|increase|reduce)\b",
            re.IGNORECASE,
        )
        for name in self.COMBAT_SECTIONS:
            for node in self._leaves(self.indonesian.find(name)):
                self.assertIsNone(
                    english.search(node.text),
                    msg=f"Kata Inggris tersisa di {name}: {node.text!r}",
                )

    def test_placeholder_order_matches_source_for_combat_text(self):
        """Game mengisi %P/%D/%Ds berurutan menurut atribut order, jadi urutannya wajib sama."""
        placeholder = re.compile(r"%(?:0?\d*[A-Za-z]|\d)")
        for name in self.COMBAT_SECTIONS:
            source = self._leaves(self.source.find(name))
            locale = self._leaves(self.indonesian.find(name))
            for a, b in zip(source, locale):
                self.assertEqual(
                    placeholder.findall(a.text),
                    placeholder.findall(b.text),
                    msg=f"Urutan placeholder berubah di {name}: {a.text!r}",
                )

    def test_skill_description_line_width(self):
        """Kotak deskripsi tidak memecah baris sendiri; jaga lebar baris."""
        skill = self.indonesian.find("skill")
        for tag in ("activeskilldescribe", "passiveskilldescribe",
                    "superioractivedescribe", "gearskill"):
            for node in skill.find(tag):
                lines = (node.text or "").split("\n")
                self.assertLessEqual(len(lines), 3, msg=node.text)
                for line in lines:
                    self.assertLessEqual(len(line), 76, msg=line)

    def test_mighty_blast_matches_screenshot_case(self):
        names = self.indonesian.find("activeskillname")
        self.assertEqual(names[53].text, "Ledakan Dahsyat")
        description = self.indonesian.find("skill/activeskilldescribe")[53].text
        self.assertIn("terpental jauh", description)
        self.assertIn("%Ds", description)

    def test_android_language_option_and_labels_exist(self):
        strings = ET.parse(
            GAME / "res/values/strings.xml"
        ).getroot()
        values = {node.attrib.get("name"): node.text for node in strings.findall("string")}
        self.assertEqual(values.get("language_indonesian"), "Bahasa Indonesia")
        self.assertEqual(values.get("change_language"), "Pilih Bahasa")
        self.assertEqual(values.get("share"), "Bagikan")
        self.assertEqual(values.get("cancel"), "Batal")

        public = ET.parse(GAME / "res/values/public.xml").getroot()
        ids = [
            node.attrib.get("id")
            for node in public.findall("public")
            if node.attrib.get("name") == "language_indonesian"
        ]
        self.assertEqual(ids, ["0x7f040065"])

        selector = (GAME / "smali/com/hz/game/be/util/BEUtil.smali").read_text()
        callback = (
            GAME / "smali/com/hz/game/be/util/BEUtil$6$1.smali"
        ).read_text()
        self.assertIn("const/4 v3, 0x6", selector)
        self.assertIn("0x7f040065", selector)
        self.assertIn("const/4 p2, 0x5", callback)
        self.assertIn("const/4 p2, 0x1", callback)


    def test_indonesian_font_slot_files_exist(self):
        """Regresi crash saat memilih Bahasa Indonesia (v2).

        Slot bahasa native nomor 1 ("cn") mencari 6 font bitmap bernama cn_*.
        ResourceManager::loadFontFile di libgame.so membaca hasil
        FNTConfigLoadFile tanpa cek NULL, jadi bila salah satu berkas hilang
        game langsung SIGSEGV begitu bahasa dipilih. Pastikan semuanya ada,
        merujuk PNG yang ada, dan punya glyph huruf/angka lengkap.
        """
        font_dir = GAME / "assets/public/font"
        names = (
            "cn_cartoonist_45", "cn_cartoonist_28", "cn_angrybirds_26",
            "cn_angrybirds_30", "cn_angrybirds_30_story", "cn_angrybirds_30_new",
        )
        wanted = set(
            ord(c) for c in
            "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789 "
        )
        for name in names:
            fnt = font_dir / f"{name}.fnt"
            self.assertTrue(fnt.exists(), msg=f"Font hilang: {fnt.name}")
            text = fnt.read_text(encoding="latin1")
            page = re.search(r'page\s+id=0\s+file="([^"]+)"', text)
            self.assertIsNotNone(page, msg=f"Baris page tidak ada di {fnt.name}")
            self.assertTrue(
                (font_dir / page.group(1)).exists(),
                msg=f"PNG atlas hilang untuk {fnt.name}: {page.group(1)}",
            )
            glyphs = {int(x) for x in re.findall(r"^char id=(\d+)", text, re.M)}
            self.assertFalse(wanted - glyphs, msg=f"Glyph kurang di {fnt.name}")


if __name__ == "__main__":
    unittest.main()
