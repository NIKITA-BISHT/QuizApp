package com.quizapp.question_service.dto;

import com.quizapp.question_service.entity.AnswerOption;
import com.quizapp.question_service.entity.Difficulty;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public record QuestionRequest(
        @NotNull Long topicId,
        @NotBlank @Size(max = 1000) String questionText,
        @NotBlank @Size(max = 500) String optionA,
        @NotBlank @Size(max = 500) String optionB,
        @NotBlank @Size(max = 500) String optionC,
        @NotBlank @Size(max = 500) String optionD,
        @NotNull AnswerOption correctOption,
        @NotNull Difficulty difficulty,
        @Size(max = 1000) String explanation) {
}