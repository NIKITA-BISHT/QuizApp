package com.quizapp.quiz_service.dto;

import com.quizapp.quiz_service.entity.Difficulty;

import java.time.Instant;

public record QuizResponse(
        Long id,
        String title,
        Long topicId,
        String topicName,
        Difficulty difficulty,
        int questionCount,
        String createdByName,
        Instant createdAt) {
}