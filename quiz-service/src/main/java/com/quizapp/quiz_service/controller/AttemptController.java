package com.quizapp.quiz_service.controller;

import com.quizapp.quiz_service.dto.AttemptResponse;
import com.quizapp.quiz_service.dto.AttemptSummaryResponse;
import com.quizapp.quiz_service.security.CurrentUser;
import com.quizapp.quiz_service.service.AttemptService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/attempts")
@RequiredArgsConstructor
public class AttemptController {

    private final AttemptService attemptService;

    @GetMapping("/me")
    public List<AttemptSummaryResponse> myAttempts(@AuthenticationPrincipal Jwt jwt) {
        return attemptService.myAttempts(CurrentUser.from(jwt));
    }

    @GetMapping("/{id}")
    public AttemptResponse get(@PathVariable Long id, @AuthenticationPrincipal Jwt jwt) {
        return attemptService.getAttempt(id, CurrentUser.from(jwt));
    }
}