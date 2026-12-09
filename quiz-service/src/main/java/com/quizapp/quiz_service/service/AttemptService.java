package com.quizapp.quiz_service.service;

import com.quizapp.quiz_service.dto.*;
import com.quizapp.quiz_service.security.CurrentUser;

import java.util.List;

public interface AttemptService {
    AttemptResponse submit(Long quizId, SubmitRequest request, CurrentUser user);
    AttemptResponse getAttempt(Long id, CurrentUser user);
    List<AttemptSummaryResponse> myAttempts(CurrentUser user);
    List<LeaderboardEntry> leaderboard(Long quizId);
    List<AttemptSummaryResponse> quizAttempts(Long quizId);
}