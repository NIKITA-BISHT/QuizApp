package com.quizapp.question_service.mapper;

import com.quizapp.question_service.dto.QuestionPublicResponse;
import com.quizapp.question_service.dto.QuestionRequest;
import com.quizapp.question_service.dto.QuestionResponse;
import com.quizapp.question_service.entity.Question;
import com.quizapp.question_service.entity.Topic;
import org.springframework.stereotype.Component;

@Component
public class QuestionMapper {

    public Question toEntity(QuestionRequest request, Topic topic) {
        Question question = new Question();
        updateEntity(question, request, topic);
        return question;
    }

    public void updateEntity(Question question, QuestionRequest request, Topic topic) {
        question.setTopic(topic);
        question.setQuestionText(request.questionText().trim());
        question.setOptionA(request.optionA().trim());
        question.setOptionB(request.optionB().trim());
        question.setOptionC(request.optionC().trim());
        question.setOptionD(request.optionD().trim());
        question.setCorrectOption(request.correctOption());
        question.setDifficulty(request.difficulty());
        question.setExplanation(request.explanation());
    }

    public QuestionResponse toResponse(Question q) {
        return new QuestionResponse(
                q.getId(),
                q.getTopic().getId(),
                q.getTopic().getName(),
                q.getQuestionText(),
                q.getOptionA(),
                q.getOptionB(),
                q.getOptionC(),
                q.getOptionD(),
                q.getCorrectOption(),
                q.getDifficulty(),
                q.getExplanation(),
                q.getCreatedAt(),
                q.getUpdatedAt());
    }

    public QuestionPublicResponse toPublicResponse(Question q) {
        return new QuestionPublicResponse(
                q.getId(),
                q.getQuestionText(),
                q.getOptionA(),
                q.getOptionB(),
                q.getOptionC(),
                q.getOptionD());
    }
}