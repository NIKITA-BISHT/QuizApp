package com.quizapp.question_service.service;

import com.quizapp.question_service.dto.TopicRequest;
import com.quizapp.question_service.dto.TopicResponse;

import java.util.List;

public interface TopicService {
    TopicResponse create(TopicRequest request);
    List<TopicResponse> getAll();
    TopicResponse getById(Long id);
}