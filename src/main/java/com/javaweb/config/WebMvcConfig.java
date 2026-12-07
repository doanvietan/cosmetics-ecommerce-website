package com.javaweb.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import com.javaweb.interceptor.AdminAuthInterceptor;
import com.javaweb.interceptor.UserAuthInterceptor;
import com.javaweb.interceptor.UserBehaviorInterceptor;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    @Autowired
    private AdminAuthInterceptor adminAuthInterceptor;

    @Autowired
    private UserAuthInterceptor userAuthInterceptor;

    @Autowired
    private UserBehaviorInterceptor userBehaviorInterceptor;

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/template/**")
                .addResourceLocations(
                        "classpath:/static/template/",
                        "file:src/main/webapp/template/",
                        "/template/"
                );
        registry.addResourceHandler("/views/**")
                .addResourceLocations(
                        "file:src/main/webapp/views/",
                        "/views/"
                );
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // Admin authentication for admin routes
        registry.addInterceptor(adminAuthInterceptor)
                .addPathPatterns(
                        "/admin", "/admin/**",
                        "/admin-dashboard", "/admin-product", "/admin-order",
                        "/admin-user", "/admin-category", "/admin-edit-product",
                        "/admin-editproduct", "/admin-edit-category", "/admin-editcategory",
                        "/admin-edit-user", "/admin-edituser"
                );

        // User authentication for protected user routes
        registry.addInterceptor(userAuthInterceptor)
                .addPathPatterns("/checkout", "/skin-profile", "/order", "/payment/**");

        // Behavior tracking for product views
        registry.addInterceptor(userBehaviorInterceptor)
                .addPathPatterns("/single-product", "/singleproduct");
    }
}
