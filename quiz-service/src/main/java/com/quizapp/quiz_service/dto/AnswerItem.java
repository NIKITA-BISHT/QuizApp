package com.quizapp.quiz_service.dto;

import com.quizapp.quiz_service.entity.AnswerOption;
import jakarta.validation.constraints.NotNull;

public record AnswerItem(@NotNull Long questionId, AnswerOption selectedOption) {
}