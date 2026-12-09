package com.quizapp.quiz_service.client;

import com.quizapp.quiz_service.dto.QuestionPublicResponse;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@FeignClient(name = "question-service", url = "${question-service.url}")
public interface QuestionClient {

    @GetMapping("/api/topics/{id}")
    TopicDto getTopic(@PathVariable("id") Long id);

    @GetMapping("/api/questions/random-ids")
    List<Long> randomIds(@RequestParam("topicId") Long topicId,
                         @RequestParam("difficulty") String difficulty,
                         @RequestParam("count") int count);

    @PostMapping("/api/questions/by-ids")
    List<QuestionPublicResponse> byIds(@RequestBody ByIdsRequestDto request);

    @PostMapping("/api/questions/evaluate")
    EvaluationDto evaluate(@RequestBody EvaluateRequestDto request);
}