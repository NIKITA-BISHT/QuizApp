package com.quizapp.quiz_service.mapper;

import com.quizapp.quiz_service.dto.AttemptAnswerResponse;
import com.quizapp.quiz_service.dto.AttemptResponse;
import com.quizapp.quiz_service.dto.AttemptSummaryResponse;
import com.quizapp.quiz_service.dto.LeaderboardEntry;
import com.quizapp.quiz_service.entity.Attempt;
import com.quizapp.quiz_service.entity.AttemptAnswer;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class AttemptMapper {

    public AttemptResponse toResponse(Attempt a) {
        List<AttemptAnswerResponse> answers = a.getAnswers().stream().map(this::toAnswerResponse).toList();
        return new AttemptResponse(a.getId(), a.getQuiz().getId(), a.getQuiz().getTitle(), a.getUserName(),
                a.getCorrectCount(), a.getTotalQuestions(), a.getPercentage(), a.getSubmittedAt(), answers);
    }

    public AttemptSummaryResponse toSummary(Attempt a) {
        return new AttemptSummaryResponse(a.getId(), a.getQuiz().getId(), a.getQuiz().getTitle(), a.getUserName(),
                a.getCorrectCount(), a.getTotalQuestions(), a.getPercentage(), a.getSubmittedAt());
    }

    public LeaderboardEntry toLeaderboardEntry(Attempt a, int rank) {
        return new LeaderboardEntry(rank, a.getUserName(), a.getCorrectCount(), a.getTotalQuestions(),
                a.getPercentage(), a.getSubmittedAt());
    }

    private AttemptAnswerResponse toAnswerResponse(AttemptAnswer x) {
        return new AttemptAnswerResponse(x.getQuestionId(), x.getQuestionText(),
                x.getOptionA(), x.getOptionB(), x.getOptionC(), x.getOptionD(),
                x.getSelectedOption(), x.getCorrectOption(), x.isCorrect(), x.getExplanation());
    }
}