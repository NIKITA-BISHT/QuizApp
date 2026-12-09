package com.quizapp.quiz_service.dto;

import java.math.BigDecimal;
import java.time.Instant;

public record AttemptSummaryResponse(
        Long id,
        Long quizId,
        String quizTitle,
        String userName,
        int correctCount,
        int totalQuestions,
        BigDecimal percentage,
        Instant submittedAt) {
}