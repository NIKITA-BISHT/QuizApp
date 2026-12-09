package com.quizapp.quiz_service.dto;

import java.math.BigDecimal;
import java.time.Instant;

public record LeaderboardEntry(
        int rank,
        String userName,
        int correctCount,
        int totalQuestions,
        BigDecimal percentage,
        Instant submittedAt) {
}