package com.quizapp.question_service.service.impl;

import com.quizapp.question_service.dto.*;
import com.quizapp.question_service.entity.Difficulty;
import com.quizapp.question_service.entity.Question;
import com.quizapp.question_service.entity.Topic;
import com.quizapp.question_service.exception.BadRequestException;
import com.quizapp.question_service.exception.ResourceNotFoundException;
import com.quizapp.question_service.mapper.QuestionMapper;
import com.quizapp.question_service.repository.QuestionRepository;
import com.quizapp.question_service.repository.QuestionSpecifications;
import com.quizapp.question_service.repository.TopicRepository;
import com.quizapp.question_service.service.QuestionService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class QuestionServiceImpl implements QuestionService {

    private static final int DEFAULT_PAGE_SIZE = 10;
    private static final int MAX_PAGE_SIZE = 100;

    private final QuestionRepository questionRepository;
    private final TopicRepository topicRepository;
    private final QuestionMapper questionMapper;

    @Override
    @Transactional
    public QuestionResponse create(QuestionRequest request) {
        Topic topic = findTopic(request.topicId());
        Question saved = questionRepository.save(questionMapper.toEntity(request, topic));
        return questionMapper.toResponse(saved);
    }

    @Override
    @Transactional(readOnly = true)
    public QuestionResponse getById(Long id) {
        return questionMapper.toResponse(findQuestion(id));
    }

    @Override
    @Transactional
    public QuestionResponse update(Long id, QuestionRequest request) {
        Question question = findQuestion(id);
        Topic topic = findTopic(request.topicId());
        questionMapper.updateEntity(question, request, topic);
        return questionMapper.toResponse(questionRepository.save(question));
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (!questionRepository.existsById(id)) {
            throw new ResourceNotFoundException("Question not found: " + id);
        }
        questionRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public PageResponse<QuestionResponse> search(Long topicId, Difficulty difficulty,
                                                 String keyword, int page, int size) {
        int safePage = Math.max(page, 0);
        int safeSize = size < 1 ? DEFAULT_PAGE_SIZE : Math.min(size, MAX_PAGE_SIZE);
        Pageable pageable = PageRequest.of(safePage, safeSize, Sort.by("id").descending());

        return PageResponse.from(
                questionRepository
                        .findAll(QuestionSpecifications.filter(topicId, difficulty, keyword), pageable)
                        .map(questionMapper::toResponse));
    }

    @Override
    @Transactional(readOnly = true)
    public List<Long> getRandomQuestionIds(Long topicId, Difficulty difficulty, int count) {
        if (count < 1) {
            throw new BadRequestException("count must be at least 1");
        }
        if (!topicRepository.existsById(topicId)) {
            throw new ResourceNotFoundException("Topic not found: " + topicId);
        }
        long available = questionRepository.countByTopicIdAndDifficulty(topicId, difficulty);
        if (available < count) {
            throw new BadRequestException("Only " + available + " " + difficulty
                    + " questions available for this topic, but " + count + " requested");
        }
        return questionRepository.findRandomIds(topicId, difficulty.name(), count);
    }

    @Override
    @Transactional(readOnly = true)
    public List<QuestionPublicResponse> getPublicByIds(ByIdsRequest request) {
        Map<Long, Question> byId = loadByIds(request.ids());
        return request.ids().stream()
                .map(byId::get)
                .map(questionMapper::toPublicResponse)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public EvaluationResponse evaluate(EvaluateRequest request) {
        List<Long> ids = request.answers().stream().map(AnswerItem::questionId).distinct().toList();
        Map<Long, Question> byId = loadByIds(ids);

        List<QuestionResultResponse> results = request.answers().stream()
                .map(answer -> {
                    Question q = byId.get(answer.questionId());
                    boolean correct = q.getCorrectOption() == answer.selectedOption();
                    return new QuestionResultResponse(q.getId(), q.getQuestionText(),
                            q.getOptionA(), q.getOptionB(), q.getOptionC(), q.getOptionD(),
                            answer.selectedOption(), q.getCorrectOption(), correct, q.getExplanation());
                })
                .toList();

        int correctCount = (int) results.stream().filter(QuestionResultResponse::correct).count();
        return new EvaluationResponse(results.size(), correctCount, results);
    }

    // ---- helpers ----

    private Question findQuestion(Long id) {
        return questionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Question not found: " + id));
    }

    private Topic findTopic(Long id) {
        return topicRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Topic not found: " + id));
    }

    private Map<Long, Question> loadByIds(List<Long> ids) {
        Map<Long, Question> byId = questionRepository.findByIdIn(ids).stream()
                .collect(Collectors.toMap(Question::getId, Function.identity()));
        List<Long> missing = ids.stream().filter(id -> !byId.containsKey(id)).distinct().toList();
        if (!missing.isEmpty()) {
            throw new ResourceNotFoundException("Questions not found: " + missing);
        }
        return byId;
    }
}