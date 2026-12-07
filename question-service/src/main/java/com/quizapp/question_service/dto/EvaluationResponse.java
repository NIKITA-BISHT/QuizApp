package com.quizapp.question_service.dto;

import java.util.List;

public record EvaluationResponse(int total, int correctCount, List<QuestionResultResponse> results) {
}