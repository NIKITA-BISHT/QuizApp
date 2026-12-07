package com.quizapp.question_service.dto;

import com.quizapp.question_service.entity.AnswerOption;
import com.quizapp.question_service.entity.Difficulty;

import java.time.Instant;

public record QuestionResponse(
        Long id,
        Long topicId,
        String topicName,
        String questionText,
        String optionA,
        String optionB,
        String optionC,
        String optionD,
        AnswerOption correctOption,
        Difficulty difficulty,
        String explanation,
        Instant createdAt,
        Instant updatedAt) {
}