package com.quizapp.question_service.dto;

public record QuestionPublicResponse(
        Long id,
        String questionText,
        String optionA,
        String optionB,
        String optionC,
        String optionD) {
}