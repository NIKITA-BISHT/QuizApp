package com.quizapp.quiz_service.client;

import com.quizapp.quiz_service.entity.AnswerOption;

public record QuestionResultDto(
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