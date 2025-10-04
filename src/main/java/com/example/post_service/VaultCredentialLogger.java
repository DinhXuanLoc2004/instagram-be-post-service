package com.example.post_service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import jakarta.annotation.PostConstruct;

@Component
public class VaultCredentialLogger {
    @Value("${spring.datasource.username}")
    private String username;

    @Value("${spring.datasource.password}")
    private String password;

    @PostConstruct
    public void logCredentials(){
        System.out.println("=== DB Credentials ===");
        System.out.println("Username: " + username);
        System.out.println("Password: " + password);
        System.out.println("======================");
    }
}
