package com.example.experiment7.dto;

import java.util.List;

public class LoginResponse {
    private String username;
    private List<String> authorities;

    public LoginResponse(String username, List<String> authorities) {
        this.username = username;
        this.authorities = authorities;
    }

    public String getUsername() {
        return username;
    }

    public List<String> getAuthorities() {
        return authorities;
    }
}
