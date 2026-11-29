package com.javaweb.util;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.reflect.TypeToken;

import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;

public class JsonUtil {

    private static final Gson gson = new GsonBuilder().create();

    private JsonUtil() {
    }

    /**
     * Chuyển đổi đối tượng Java sang chuỗi JSON
     *
     * @param obj đối tượng cần chuyển đổi
     * @return chuỗi JSON
     */
    public static String toJson(Object obj) {
        if (obj == null) {
            return null;
        }
        return gson.toJson(obj);
    }

    /**
     * Chuyển đổi chuỗi JSON sang đối tượng Java theo kiểu chỉ định
     *
     * @param json chuỗi JSON
     * @param clazz lớp đối tượng đích
     * @param <T> kiểu dữ liệu
     * @return đối tượng đã parse hoặc null nếu json rỗng
     */
    public static <T> T fromJson(String json, Class<T> clazz) {
        if (json == null || json.trim().isEmpty()) {
            return null;
        }
        return gson.fromJson(json, clazz);
    }

    /**
     * Chuyển đổi mảng JSON sang danh sách List<T>
     *
     * @param json chuỗi mảng JSON
     * @param clazz lớp đối tượng phần tử
     * @param <T> kiểu dữ liệu
     * @return danh sách các đối tượng hoặc danh sách rỗng nếu json rỗng
     */
    public static <T> List<T> fromJsonList(String json, Class<T> clazz) {
        if (json == null || json.trim().isEmpty()) {
            return new ArrayList<>();
        }
        Type listType = TypeToken.getParameterized(List.class, clazz).getType();
        List<T> list = gson.fromJson(json, listType);
        return (list != null) ? list : new ArrayList<>();
    }
}
