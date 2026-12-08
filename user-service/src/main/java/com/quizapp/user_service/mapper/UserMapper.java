package com.quizapp.user_service.mapper;

import com.quizapp.user_service.dto.UserResponse;
import com.quizapp.user_service.entity.User;
import org.springframework.stereotype.Component;

@Component
public class UserMapper {

    public UserResponse toResponse(User user) {
        return new UserResponse(user.getId(), user.getName(), user.getEmail(), user.getRole());
    }
}