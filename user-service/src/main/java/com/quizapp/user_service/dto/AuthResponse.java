package com.quizapp.user_service.dto;

public record AuthResponse(String token, String tokenType, long expiresInSeconds, UserResponse user) {
}