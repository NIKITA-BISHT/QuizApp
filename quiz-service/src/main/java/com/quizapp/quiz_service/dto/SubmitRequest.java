package com.quizapp.quiz_service.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;

import java.util.List;

public record SubmitRequest(@NotNull List<@Valid AnswerItem> answers) {
}