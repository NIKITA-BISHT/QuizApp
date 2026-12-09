package com.quizapp.quiz_service.client;

import java.util.List;

public record ByIdsRequestDto(List<Long> ids) {
}