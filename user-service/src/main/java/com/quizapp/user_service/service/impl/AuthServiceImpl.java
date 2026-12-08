package com.quizapp.user_service.service.impl;

import com.quizapp.user_service.dto.AuthResponse;
import com.quizapp.user_service.dto.LoginRequest;
import com.quizapp.user_service.dto.RegisterRequest;
import com.quizapp.user_service.dto.UserResponse;
import com.quizapp.user_service.entity.Role;
import com.quizapp.user_service.entity.User;
import com.quizapp.user_service.exception.DuplicateResourceException;
import com.quizapp.user_service.exception.InvalidCredentialsException;
import com.quizapp.user_service.exception.ResourceNotFoundException;
import com.quizapp.user_service.mapper.UserMapper;
import com.quizapp.user_service.repository.UserRepository;
import com.quizapp.user_service.service.AuthService;
import com.quizapp.user_service.service.JwtService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final UserMapper userMapper;

    @Override
    @Transactional
    public AuthResponse register(RegisterRequest request) {
        String email = request.email().trim().toLowerCase();
        if (userRepository.existsByEmail(email)) {
            throw new DuplicateResourceException("An account with this email already exists");
        }
        User user = new User();
        user.setName(request.name().trim());
        user.setEmail(email);
        user.setPasswordHash(passwordEncoder.encode(request.password()));
        user.setRole(Role.USER);
        return buildAuthResponse(userRepository.save(user));
    }

    @Override
    @Transactional(readOnly = true)
    public AuthResponse login(LoginRequest request) {
        User user = userRepository.findByEmail(request.email().trim().toLowerCase())
                .filter(u -> passwordEncoder.matches(request.password(), u.getPasswordHash()))
                .orElseThrow(() -> new InvalidCredentialsException("Invalid email or password"));
        return buildAuthResponse(user);
    }

    @Override
    @Transactional(readOnly = true)
    public UserResponse getCurrentUser(Long userId) {
        return userRepository.findById(userId)
                .map(userMapper::toResponse)
                .orElseThrow(() -> new ResourceNotFoundException("User not found: " + userId));
    }

    private AuthResponse buildAuthResponse(User user) {
        return new AuthResponse(jwtService.generateToken(user), "Bearer",
                jwtService.getExpirationSeconds(), userMapper.toResponse(user));
    }
}