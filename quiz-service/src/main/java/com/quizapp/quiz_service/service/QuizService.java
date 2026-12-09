package com.quizapp.quiz_service.service;

import com.quizapp.quiz_service.dto.CreateQuizRequest;
import com.quizapp.quiz_service.dto.QuestionPublicResponse;
import com.quizapp.quiz_service.dto.QuizResponse;
import com.quizapp.quiz_service.security.CurrentUser;

import java.util.List;

public interface QuizService {
    QuizResponse create(CreateQuizRequest request, CurrentUser user);
    List<QuizResponse> list(Long topicId);
    QuizResponse get(Long id);
    List<QuestionPublicResponse> getQuestions(Long quizId);
    void delete(Long id);
}