package com.quizapp.question_service.dto;

import com.quizapp.question_service.entity.AnswerOption;
import jakarta.validation.constraints.NotNull;

public record AnswerItem(@NotNull Long questionId, AnswerOption selectedOption) {
}