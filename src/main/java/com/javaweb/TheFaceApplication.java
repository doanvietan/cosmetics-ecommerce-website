package com.javaweb;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

/**
 * TheFace Cosmetics Spring Boot Application Entry Point
 * Supports both standalone execution (embedded Tomcat) and external WAR deployment.
 */
@SpringBootApplication
public class TheFaceApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder builder) {
        return builder.sources(TheFaceApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(TheFaceApplication.class, args);
    }
}
