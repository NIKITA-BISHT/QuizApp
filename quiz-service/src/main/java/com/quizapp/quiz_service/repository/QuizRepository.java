package com.quizapp.quiz_service.repository;

import com.quizapp.quiz_service.entity.Quiz;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface QuizRepository extends JpaRepository<Quiz, Long> {

    @Override
    @EntityGraph(attributePaths = "questionIds")
    Optional<Quiz> findById(Long id);

    List<Quiz> findAllByOrderByCreatedAtDesc();

    List<Quiz> findByTopicIdOrderByCreatedAtDesc(Long topicId);
}