package com.quizapp.quiz_service.mapper;

import com.quizapp.quiz_service.dto.QuizResponse;
import com.quizapp.quiz_service.entity.Quiz;
import org.springframework.stereotype.Component;

@Component
public class QuizMapper {

    public QuizResponse toResponse(Quiz q) {
        return new QuizResponse(q.getId(), q.getTitle(), q.getTopicId(), q.getTopicName(),
                q.getDifficulty(), q.getQuestionCount(), q.getCreatedByName(), q.getCreatedAt());
    }
}