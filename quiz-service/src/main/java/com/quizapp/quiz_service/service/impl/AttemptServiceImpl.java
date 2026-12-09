package com.quizapp.quiz_service.service.impl;

import com.quizapp.quiz_service.client.EvaluateRequestDto;
import com.quizapp.quiz_service.client.EvaluationDto;
import com.quizapp.quiz_service.client.QuestionClient;
import com.quizapp.quiz_service.client.QuestionResultDto;
import com.quizapp.quiz_service.dto.*;
import com.quizapp.quiz_service.entity.AnswerOption;
import com.quizapp.quiz_service.entity.Attempt;
import com.quizapp.quiz_service.entity.AttemptAnswer;
import com.quizapp.quiz_service.entity.Quiz;
import com.quizapp.quiz_service.exception.BadRequestException;
import com.quizapp.quiz_service.exception.ForbiddenException;
import com.quizapp.quiz_service.exception.ResourceNotFoundException;
import com.quizapp.quiz_service.mapper.AttemptMapper;
import com.quizapp.quiz_service.repository.AttemptRepository;
import com.quizapp.quiz_service.repository.QuizRepository;
import com.quizapp.quiz_service.security.CurrentUser;
import com.quizapp.quiz_service.service.AttemptService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.IntStream;

@Service
@RequiredArgsConstructor
public class AttemptServiceImpl implements AttemptService {

    private static final int LEADERBOARD_SIZE = 10;

    private final QuizRepository quizRepository;
    private final AttemptRepository attemptRepository;
    private final QuestionClient questionClient;
    private final AttemptMapper attemptMapper;

    // Not @Transactional on purpose: the remote evaluate call must not hold a DB connection.
    @Override
    public AttemptResponse submit(Long quizId, SubmitRequest request, CurrentUser user) {
        Quiz quiz = quizRepository.findById(quizId)
                .orElseThrow(() -> new ResourceNotFoundException("Quiz not found: " + quizId));
        List<Long> quizQuestionIds = quiz.getQuestionIds();
        Set<Long> allowed = new HashSet<>(quizQuestionIds);

        Map<Long, AnswerOption> selected = new HashMap<>();
        for (AnswerItem answer : request.answers()) {
            if (!allowed.contains(answer.questionId())) {
                throw new BadRequestException("Question " + answer.questionId() + " does not belong to this quiz");
            }
            if (selected.containsKey(answer.questionId())) {
                throw new BadRequestException("Question " + answer.questionId() + " was answered more than once");
            }
            selected.put(answer.questionId(), answer.selectedOption());
        }

        // Every quiz question is evaluated; skipped ones go through as null (wrong).
        List<AnswerItem> fullAnswers = quizQuestionIds.stream()
                .map(id -> new AnswerItem(id, selected.get(id)))
                .toList();
        EvaluationDto evaluation = questionClient.evaluate(new EvaluateRequestDto(fullAnswers));

        Attempt attempt = new Attempt();
        attempt.setQuiz(quiz);
        attempt.setUserId(user.id());
        attempt.setUserName(user.name());
        attempt.setCorrectCount(evaluation.correctCount());
        attempt.setTotalQuestions(evaluation.total());
        attempt.setPercentage(percentage(evaluation.correctCount(), evaluation.total()));

        int order = 0;
        for (QuestionResultDto r : evaluation.results()) {
            AttemptAnswer answer = new AttemptAnswer();
            answer.setAttempt(attempt);
            answer.setSortOrder(order++);
            answer.setQuestionId(r.questionId());
            answer.setQuestionText(r.questionText());
            answer.setOptionA(r.optionA());
            answer.setOptionB(r.optionB());
            answer.setOptionC(r.optionC());
            answer.setOptionD(r.optionD());
            answer.setSelectedOption(r.selectedOption());
            answer.setCorrectOption(r.correctOption());
            answer.setCorrect(r.correct());
            answer.setExplanation(r.explanation());
            attempt.getAnswers().add(answer);
        }

        return attemptMapper.toResponse(attemptRepository.save(attempt));
    }

    @Override
    @Transactional(readOnly = true)
    public AttemptResponse getAttempt(Long id, CurrentUser user) {
        Attempt attempt = attemptRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Attempt not found: " + id));
        if (!user.admin() && !attempt.getUserId().equals(user.id())) {
            throw new ForbiddenException("You can only view your own attempts");
        }
        return attemptMapper.toResponse(attempt);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AttemptSummaryResponse> myAttempts(CurrentUser user) {
        return attemptRepository.findByUserIdOrderBySubmittedAtDesc(user.id()).stream()
                .map(attemptMapper::toSummary)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<LeaderboardEntry> leaderboard(Long quizId) {
        requireQuiz(quizId);
        List<Attempt> top = attemptRepository.findByQuizIdOrderByCorrectCountDescSubmittedAtAsc(
                quizId, PageRequest.of(0, LEADERBOARD_SIZE));
        return IntStream.range(0, top.size())
                .mapToObj(i -> attemptMapper.toLeaderboardEntry(top.get(i), i + 1))
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<AttemptSummaryResponse> quizAttempts(Long quizId) {
        requireQuiz(quizId);
        return attemptRepository.findByQuizIdOrderBySubmittedAtDesc(quizId).stream()
                .map(attemptMapper::toSummary)
                .toList();
    }

    private void requireQuiz(Long quizId) {
        if (!quizRepository.existsById(quizId)) {
            throw new ResourceNotFoundException("Quiz not found: " + quizId);
        }
    }

    private BigDecimal percentage(int correct, int total) {
        if (total == 0) {
            return BigDecimal.ZERO.setScale(2);
        }
        return BigDecimal.valueOf(correct).multiply(BigDecimal.valueOf(100))
                .divide(BigDecimal.valueOf(total), 2, RoundingMode.HALF_UP);
    }
}