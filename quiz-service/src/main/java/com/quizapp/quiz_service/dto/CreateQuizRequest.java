package com.quizapp.quiz_service.dto;

import com.quizapp.quiz_service.entity.Difficulty;
import jakarta.validation.constraints.*;

public record CreateQuizRequest(
        @NotBlank @Size(min = 3, max = 100) String title,
        @NotNull Long topicId,
        @NotNull Difficulty difficulty,
        @NotNull @Min(5) @Max(30) Integer questionCount) {
}