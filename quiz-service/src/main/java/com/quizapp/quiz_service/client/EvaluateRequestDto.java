package com.quizapp.quiz_service.client;

import com.quizapp.quiz_service.dto.AnswerItem;

import java.util.List;

public record EvaluateRequestDto(List<AnswerItem> answers) {
}