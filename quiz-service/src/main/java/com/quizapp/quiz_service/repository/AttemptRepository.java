package com.quizapp.quiz_service.repository;

import com.quizapp.quiz_service.entity.Attempt;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface AttemptRepository extends JpaRepository<Attempt, Long> {

    List<Attempt> findByQuizIdOrderByCorrectCountDescSubmittedAtAsc(Long quizId, Pageable pageable);

    List<Attempt> findByQuizIdOrderBySubmittedAtDesc(Long quizId);

    @EntityGraph(attributePaths = "quiz")
    List<Attempt> findByUserIdOrderBySubmittedAtDesc(Long userId);
}