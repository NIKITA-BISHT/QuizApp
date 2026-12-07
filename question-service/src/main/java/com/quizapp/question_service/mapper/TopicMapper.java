package com.quizapp.question_service.mapper;

import com.quizapp.question_service.dto.TopicRequest;
import com.quizapp.question_service.dto.TopicResponse;
import com.quizapp.question_service.entity.Topic;
import org.springframework.stereotype.Component;

@Component
public class TopicMapper {

    public Topic toEntity(TopicRequest request) {
        Topic topic = new Topic();
        topic.setName(request.name().trim());
        topic.setDescription(request.description());
        return topic;
    }

    public TopicResponse toResponse(Topic topic) {
        return new TopicResponse(topic.getId(), topic.getName(), topic.getDescription());
    }
}