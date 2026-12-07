package com.javaweb.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * Tiện ích mã hóa và xác thực mật khẩu bằng chuẩn BCrypt (có tương thích ngược với tài khoản cũ).
 */
public class PasswordUtil {

    private static final BCryptPasswordEncoder BCRYPT_ENCODER = new BCryptPasswordEncoder(10);

    private PasswordUtil() {
    }

    /**
     * Mã hóa mật khẩu bằng thuật toán BCrypt (tự sinh salt ngẫu nhiên)
     *
     * @param password mật khẩu gốc
     * @return chuỗi hash BCrypt ($2a$10$...) hoặc null nếu password là null
     */
    public static String hashPassword(String password) {
        if (password == null) {
            return null;
        }
        return BCRYPT_ENCODER.encode(password);
    }

    /**
     * Kiểm tra chuỗi lưu trong DB đã được mã hóa theo chuẩn BCrypt hay chưa
     */
    public static boolean isBcryptHash(String storedPassword) {
        if (storedPassword == null || storedPassword.length() < 59) {
            return false;
        }
        return storedPassword.startsWith("$2a$")
                || storedPassword.startsWith("$2b$")
                || storedPassword.startsWith("$2y$");
    }

    /**
     * Xác thực mật khẩu người dùng nhập với mật khẩu lưu trong DB.
     * Hỗ trợ chuẩn BCrypt và tương thích ngược với SHA-256 / plain-text của tài khoản cũ.
     *
     * @param rawPassword    mật khẩu thô người dùng nhập
     * @param storedPassword mật khẩu đã lưu trong DB
     * @return true nếu mật khẩu hợp lệ
     */
    public static boolean checkPassword(String rawPassword, String storedPassword) {
        if (rawPassword == null || storedPassword == null) {
            return false;
        }
        if (isBcryptHash(storedPassword)) {
            return BCRYPT_ENCODER.matches(rawPassword, storedPassword);
        }
        // Tương thích ngược với tài khoản cũ dùng SHA-256 (64 ký tự hex) hoặc plain-text
        if (storedPassword.length() == 64 && storedPassword.matches("^[0-9a-fA-F]{64}$")) {
            return storedPassword.equalsIgnoreCase(legacySha256(rawPassword));
        }
        return storedPassword.equals(rawPassword);
    }

    private static String legacySha256(String password) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] encodedHash = digest.digest(password.getBytes(StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder();
            for (byte b : encodedHash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 algorithm not found", e);
        }
    }
}
