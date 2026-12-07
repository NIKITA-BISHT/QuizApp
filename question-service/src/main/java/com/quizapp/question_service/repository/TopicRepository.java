package com.quizapp.question_service.repository;

import com.quizapp.question_service.entity.Topic;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TopicRepository extends JpaRepository<Topic, Long> {
    boolean existsByNameIgnoreCase(String name);
}