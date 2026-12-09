package com.quizapp.quiz_service.security;

import org.springframework.security.oauth2.jwt.Jwt;

public record CurrentUser(Long id, String name, boolean admin) {

    public static CurrentUser from(Jwt jwt) {
        return new CurrentUser(
                Long.valueOf(jwt.getSubject()),
                jwt.getClaimAsString("name"),
                "ADMIN".equals(jwt.getClaimAsString("role")));
    }
}