package com.quizapp.user_service.service;

import com.quizapp.user_service.dto.AuthResponse;
import com.quizapp.user_service.dto.LoginRequest;
import com.quizapp.user_service.dto.RegisterRequest;
import com.quizapp.user_service.dto.UserResponse;

public interface AuthService {
    AuthResponse register(RegisterRequest request);
    AuthResponse login(LoginRequest request);
    UserResponse getCurrentUser(Long userId);
}