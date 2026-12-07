package com.quizapp.question_service.controller;

import com.quizapp.question_service.dto.*;
import com.quizapp.question_service.entity.Difficulty;
import com.quizapp.question_service.service.QuestionService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/questions")
@RequiredArgsConstructor
public class QuestionController {

    private final QuestionService questionService;

    // ---- admin: CRUD + list ----

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public QuestionResponse create(@Valid @RequestBody QuestionRequest request) {
        return questionService.create(request);
    }

    @GetMapping("/{id}")
    public QuestionResponse getById(@PathVariable Long id) {
        return questionService.getById(id);
    }

    @PutMapping("/{id}")
    public QuestionResponse update(@PathVariable Long id, @Valid @RequestBody QuestionRequest request) {
        return questionService.update(id, request);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable Long id) {
        questionService.delete(id);
    }

    @GetMapping
    public PageResponse<QuestionResponse> search(
            @RequestParam(required = false) Long topicId,
            @RequestParam(required = false) Difficulty difficulty,
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        return questionService.search(topicId, difficulty, keyword, page, size);
    }

    // ---- used by Quiz Service ----

    @GetMapping("/random-ids")
    public List<Long> randomIds(@RequestParam Long topicId,
                                @RequestParam Difficulty difficulty,
                                @RequestParam int count) {
        return questionService.getRandomQuestionIds(topicId, difficulty, count);
    }

    @PostMapping("/by-ids")
    public List<QuestionPublicResponse> byIds(@Valid @RequestBody ByIdsRequest request) {
        return questionService.getPublicByIds(request);
    }

    @PostMapping("/evaluate")
    public EvaluationResponse evaluate(@Valid @RequestBody EvaluateRequest request) {
        return questionService.evaluate(request);
    }
}