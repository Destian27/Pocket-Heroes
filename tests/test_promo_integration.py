import os
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEC = os.path.join(ROOT, "pocket-heroes-decompiled")
CRYSTAL = bytes.fromhex("08b5101c1521012213f02cff08bd")
GOBLIN = bytes.fromhex("08b5101c012113f0c3fa08bd")


class TestPromoIntegration(unittest.TestCase):
    def test_native_stubs_in_both_abis(self):
        for abi in ("armeabi-v7a", "armeabi"):
            with open(os.path.join(DEC, "lib", abi, "libgame.so"), "rb") as f:
                d = f.read()
            self.assertEqual(d[0x2A4E28:0x2A4E28 + len(CRYSTAL)], CRYSTAL)
            self.assertEqual(d[0x2A57A8:0x2A57A8 + len(GOBLIN)], GOBLIN)

    def test_smali_hooks(self):
        sm = os.path.join(DEC, "smali", "com")
        with open(os.path.join(sm, "droidhang", "promo", "PromoRedeemer.smali"), encoding="utf-8") as f:
            t = f.read()
        self.assertIn("redeem_promo_code_device", t)
        self.assertIn("nOnGetMyInfoSucceed(I)V", t)
        self.assertIn("nOnGetFriendsInfoSucceed(I)V", t)
        with open(os.path.join(sm, "droidhang", "uicontrol", "DHEditBox$1.smali"), encoding="utf-8") as f:
            self.assertIn("PromoRedeemer;->isPromoTitle", f.read())
        with open(os.path.join(sm, "hz", "game", "be", "sns", "DHFacebook.smali"), encoding="utf-8") as f:
            t = f.read()
        self.assertIn(".method public static native nOnGetMyInfoSucceed(I)V", t)
        self.assertIn(".method public static native nOnGetFriendsInfoSucceed(I)V", t)

    def test_cocos_dialog_hook(self):
        sm = os.path.join(DEC, "smali", "org", "cocos2dx", "lib")
        with open(os.path.join(sm, "Cocos2dxEditBoxDialog$2.smali"), encoding="utf-8") as f:
            self.assertIn("PromoRedeemer;->interceptDialog", f.read())


    def test_show_edit_box2_hook(self):
        # Dialog Gift Code lewat showEditBox2 juga harus dialihkan ke Supabase,
        # kalau tidak game memanggil server lama dan menampilkan "Network error".
        sm = os.path.join(DEC, "smali", "com", "droidhang", "uicontrol")
        with open(os.path.join(sm, "DHEditBox$2.smali"), encoding="utf-8") as f:
            t = f.read()
        self.assertIn("PromoRedeemer;->isPromoTitle", t)
        self.assertIn("PromoRedeemer;->applyPending", t)
        self.assertIn(":ph_show", t)

    def test_redeem_messages(self):
        with open(os.path.join(DEC, "smali", "com", "droidhang", "promo", "PromoRedeemer.smali"), encoding="utf-8") as f:
            t = f.read()
        self.assertIn("Berhasil! Crystal +", t)
        self.assertIn("Layanan kode promo belum siap", t)


if __name__ == "__main__":
    unittest.main()
