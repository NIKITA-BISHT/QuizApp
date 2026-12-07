package com.quizapp.question_service.dto;

import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;

import java.util.List;

public record ByIdsRequest(@NotEmpty List<@NotNull Long> ids) {
}