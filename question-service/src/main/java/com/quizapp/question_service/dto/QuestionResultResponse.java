package com.quizapp.question_service.dto;

import com.quizapp.question_service.entity.AnswerOption;

public record QuestionResultResponse(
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