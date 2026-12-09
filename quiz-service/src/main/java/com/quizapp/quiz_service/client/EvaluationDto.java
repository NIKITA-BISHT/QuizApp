package com.quizapp.quiz_service.client;

import java.util.List;

public record EvaluationDto(int total, int correctCount, List<QuestionResultDto> results) {
}