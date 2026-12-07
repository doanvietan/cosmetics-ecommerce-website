package com.javaweb.util;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class PasswordUtilTest {

    @Test
    void hashPassword_shouldGenerateValidBcryptHash() {
        String raw = "TheFace@2026";
        String hash = PasswordUtil.hashPassword(raw);

        assertTrue(PasswordUtil.isBcryptHash(hash));
        assertNotEquals(raw, hash);
        assertTrue(PasswordUtil.checkPassword(raw, hash));
        assertFalse(PasswordUtil.checkPassword("WrongPassword", hash));
    }

    @Test
    void checkPassword_shouldSupportLegacyPlainText() {
        assertTrue(PasswordUtil.checkPassword("1234", "1234"));
        assertFalse(PasswordUtil.checkPassword("wrong", "1234"));
    }
}
