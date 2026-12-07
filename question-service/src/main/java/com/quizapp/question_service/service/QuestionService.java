package com.quizapp.question_service.service;

import com.quizapp.question_service.dto.*;
import com.quizapp.question_service.entity.Difficulty;

import java.util.List;

public interface QuestionService {
    QuestionResponse create(QuestionRequest request);
    QuestionResponse getById(Long id);
    QuestionResponse update(Long id, QuestionRequest request);
    void delete(Long id);
    PageResponse<QuestionResponse> search(Long topicId, Difficulty difficulty, String keyword, int page, int size);
    List<Long> getRandomQuestionIds(Long topicId, Difficulty difficulty, int count);
    List<QuestionPublicResponse> getPublicByIds(ByIdsRequest request);
    EvaluationResponse evaluate(EvaluateRequest request);
}