package com.quizapp.question_service.service.impl;

import com.quizapp.question_service.dto.TopicRequest;
import com.quizapp.question_service.dto.TopicResponse;
import com.quizapp.question_service.entity.Topic;
import com.quizapp.question_service.exception.DuplicateResourceException;
import com.quizapp.question_service.mapper.TopicMapper;
import com.quizapp.question_service.repository.TopicRepository;
import com.quizapp.question_service.service.TopicService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.quizapp.question_service.exception.ResourceNotFoundException;

import java.util.List;

@Service
@RequiredArgsConstructor
public class TopicServiceImpl implements TopicService {

    private final TopicRepository topicRepository;
    private final TopicMapper topicMapper;

    @Override
    @Transactional
    public TopicResponse create(TopicRequest request) {
        String name = request.name().trim();
        if (topicRepository.existsByNameIgnoreCase(name)) {
            throw new DuplicateResourceException("Topic already exists: " + name);
        }
        Topic saved = topicRepository.save(topicMapper.toEntity(request));
        return topicMapper.toResponse(saved);
    }

    @Override
    @Transactional(readOnly = true)
    public List<TopicResponse> getAll() {
        return topicRepository.findAll(Sort.by("name")).stream()
                .map(topicMapper::toResponse)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public TopicResponse getById(Long id) {
        return topicRepository.findById(id)
                .map(topicMapper::toResponse)
                .orElseThrow(() -> new ResourceNotFoundException("Topic not found: " + id));
    }

}