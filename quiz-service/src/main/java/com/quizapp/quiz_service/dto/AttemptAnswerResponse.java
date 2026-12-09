package com.quizapp.quiz_service.dto;

import com.quizapp.quiz_service.entity.AnswerOption;

public record AttemptAnswerResponse(
        Long questionId,
        String questionText,
        String optionA,
        String optionB,
        String optionC,
        String optionD,
        AnswerOption selectedOption,
        AnswerOption correctOption,
        boolean correct,
        String explanation) {
}