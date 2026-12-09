package com.quizapp.quiz_service.dto;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public record AttemptResponse(
        Long id,
        Long quizId,
        String quizTitle,
        String userName,
        int correctCount,
        int totalQuestions,
        BigDecimal percentage,
        Instant submittedAt,
        List<AttemptAnswerResponse> answers) {
}