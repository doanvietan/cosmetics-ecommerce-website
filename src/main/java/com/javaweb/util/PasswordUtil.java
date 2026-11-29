package com.javaweb.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class PasswordUtil {

    private PasswordUtil() {
    }

    /**
     * Băm mật khẩu bằng thuật toán SHA-256 trả về chuỗi hex
     *
     * @param password mật khẩu gốc
     * @return chuỗi hex đại diện cho hash SHA-256 hoặc null nếu password là null
     */
    public static String hashPassword(String password) {
        if (password == null) {
            return null;
        }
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

    /**
     * Kiểm tra tính hợp lệ của mật khẩu thô so với mật khẩu đã băm (hoặc plain-text kế thừa)
     *
     * @param rawPassword mật khẩu thô người dùng nhập
     * @param hashedPassword mật khẩu đã băm lưu trong DB (hoặc mật khẩu cũ)
     * @return true nếu mật khẩu khớp, false nếu không
     */
    public static boolean checkPassword(String rawPassword, String hashedPassword) {
        if (rawPassword == null || hashedPassword == null) {
            return false;
        }
        String hashedRaw = hashPassword(rawPassword);
        return hashedPassword.equalsIgnoreCase(hashedRaw) || hashedPassword.equals(rawPassword);
    }
}
