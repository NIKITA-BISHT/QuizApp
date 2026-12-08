package com.quizapp.user_service.dto;

import com.quizapp.user_service.entity.Role;

public record UserResponse(Long id, String name, String email, Role role) {
}