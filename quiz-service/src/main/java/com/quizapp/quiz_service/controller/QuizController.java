package com.quizapp.quiz_service.controller;

import com.quizapp.quiz_service.dto.*;
import com.quizapp.quiz_service.security.CurrentUser;
import com.quizapp.quiz_service.service.AttemptService;
import com.quizapp.quiz_service.service.QuizService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/quizzes")
@RequiredArgsConstructor
public class QuizController {

    private final QuizService quizService;
    private final AttemptService attemptService;

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public QuizResponse create(@Valid @RequestBody CreateQuizRequest request,
                               @AuthenticationPrincipal Jwt jwt) {
        return quizService.create(request, CurrentUser.from(jwt));
    }

    @GetMapping
    public List<QuizResponse> list(@RequestParam(required = false) Long topicId) {
        return quizService.list(topicId);
    }

    @GetMapping("/{id}")
    public QuizResponse get(@PathVariable Long id) {
        return quizService.get(id);
    }

    @GetMapping("/{id}/questions")
    public List<QuestionPublicResponse> questions(@PathVariable Long id) {
        return quizService.getQuestions(id);
    }

    @PostMapping("/{id}/submit")
    @ResponseStatus(HttpStatus.CREATED)
    public AttemptResponse submit(@PathVariable Long id,
                                  @Valid @RequestBody SubmitRequest request,
                                  @AuthenticationPrincipal Jwt jwt) {
        return attemptService.submit(id, request, CurrentUser.from(jwt));
    }

    @GetMapping("/{id}/leaderboard")
    public List<LeaderboardEntry> leaderboard(@PathVariable Long id) {
        return attemptService.leaderboard(id);
    }

    @GetMapping("/{id}/attempts")
    public List<AttemptSummaryResponse> attempts(@PathVariable Long id) {
        return attemptService.quizAttempts(id);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable Long id) {
        quizService.delete(id);
    }
}