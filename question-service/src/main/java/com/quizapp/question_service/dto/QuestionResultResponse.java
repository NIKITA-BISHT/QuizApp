package com.quizapp.question_service.dto;

import com.quizapp.question_service.entity.AnswerOption;

public record QuestionResultResponse(
        Long questionId,
        AnswerOption selectedOption,
        AnswerOption correctOption,
        boolean correct,
        String explanation) {
}