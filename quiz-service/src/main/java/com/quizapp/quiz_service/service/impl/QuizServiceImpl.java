package com.quizapp.quiz_service.service.impl;

import com.quizapp.quiz_service.client.ByIdsRequestDto;
import com.quizapp.quiz_service.client.QuestionClient;
import com.quizapp.quiz_service.client.TopicDto;
import com.quizapp.quiz_service.dto.CreateQuizRequest;
import com.quizapp.quiz_service.dto.QuestionPublicResponse;
import com.quizapp.quiz_service.dto.QuizResponse;
import com.quizapp.quiz_service.entity.Quiz;
import com.quizapp.quiz_service.exception.ResourceNotFoundException;
import com.quizapp.quiz_service.mapper.QuizMapper;
import com.quizapp.quiz_service.repository.QuizRepository;
import com.quizapp.quiz_service.security.CurrentUser;
import com.quizapp.quiz_service.service.QuizService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
public class QuizServiceImpl implements QuizService {

    private final QuizRepository quizRepository;
    private final QuestionClient questionClient;
    private final QuizMapper quizMapper;

    // Not @Transactional on purpose: no DB connection is held during the remote calls.
    @Override
    public QuizResponse create(CreateQuizRequest request, CurrentUser user) {
        TopicDto topic = questionClient.getTopic(request.topicId());
        List<Long> questionIds = questionClient.randomIds(
                topic.id(), request.difficulty().name(), request.questionCount());

        Quiz quiz = new Quiz();
        quiz.setTitle(request.title().trim());
        quiz.setTopicId(topic.id());
        quiz.setTopicName(topic.name());
        quiz.setDifficulty(request.difficulty());
        quiz.setQuestionCount(questionIds.size());
        quiz.setCreatedByUserId(user.id());
        quiz.setCreatedByName(user.name());
        quiz.setQuestionIds(new ArrayList<>(questionIds));

        return quizMapper.toResponse(quizRepository.save(quiz));
    }

    @Override
    @Transactional(readOnly = true)
    public List<QuizResponse> list(Long topicId) {
        List<Quiz> quizzes = topicId == null
                ? quizRepository.findAllByOrderByCreatedAtDesc()
                : quizRepository.findByTopicIdOrderByCreatedAtDesc(topicId);
        return quizzes.stream().map(quizMapper::toResponse).toList();
    }

    @Override
    public QuizResponse get(Long id) {
        return quizMapper.toResponse(findQuiz(id));
    }

    @Override
    public List<QuestionPublicResponse> getQuestions(Long quizId) {
        Quiz quiz = findQuiz(quizId);
        return questionClient.byIds(new ByIdsRequestDto(quiz.getQuestionIds()));
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (!quizRepository.existsById(id)) {
            throw new ResourceNotFoundException("Quiz not found: " + id);
        }
        quizRepository.deleteById(id);
    }

    private Quiz findQuiz(Long id) {
        return quizRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Quiz not found: " + id));
    }
}