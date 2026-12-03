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


if __name__ == "__main__":
    unittest.main()
