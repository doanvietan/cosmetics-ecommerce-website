package com.javaweb.util;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class ConfigUtil {

    private static Properties properties;

    private ConfigUtil() {
    }

    /**
     * Tải cấu hình lười (lazy loading) theo mẫu singleton
     */
    private static synchronized Properties getProperties() {
        if (properties == null) {
            properties = new Properties();
            try (InputStream input = ConfigUtil.class.getClassLoader().getResourceAsStream("config.properties")) {
                if (input != null) {
                    properties.load(input);
                } else {
                    System.err.println("Không tìm thấy tệp config.properties trên classpath");
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
            // Ghi đè bằng config-local.properties (nếu có) để giữ bí mật API key trên máy local
            try (InputStream localInput = ConfigUtil.class.getClassLoader().getResourceAsStream("config-local.properties")) {
                if (localInput != null) {
                    properties.load(localInput);
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
        return properties;
    }

    /**
     * Lấy giá trị cấu hình theo khóa
     *
     * @param key khóa cấu hình
     * @return giá trị chuỗi hoặc null nếu không tồn tại
     */
    public static String get(String key) {
        return getProperties().getProperty(key);
    }

    /**
     * Lấy giá trị cấu hình theo khóa với giá trị mặc định
     *
     * @param key khóa cấu hình
     * @param defaultValue giá trị mặc định nếu không tìm thấy khóa
     * @return giá trị cấu hình hoặc defaultValue
     */
    public static String get(String key, String defaultValue) {
        return getProperties().getProperty(key, defaultValue);
    }

    /**
     * Lấy giá trị kiểu int
     */
    public static int getInt(String key, int defaultValue) {
        String val = get(key);
        if (val != null) {
            try {
                return Integer.parseInt(val.trim());
            } catch (NumberFormatException ignored) {
            }
        }
        return defaultValue;
    }

    /**
     * Lấy giá trị kiểu double
     */
    public static double getDouble(String key, double defaultValue) {
        String val = get(key);
        if (val != null) {
            try {
                return Double.parseDouble(val.trim());
            } catch (NumberFormatException ignored) {
            }
        }
        return defaultValue;
    }

    /**
     * Lấy giá trị kiểu boolean
     */
    public static boolean getBoolean(String key, boolean defaultValue) {
        String val = get(key);
        if (val != null) {
            return Boolean.parseBoolean(val.trim());
        }
        return defaultValue;
    }
}
