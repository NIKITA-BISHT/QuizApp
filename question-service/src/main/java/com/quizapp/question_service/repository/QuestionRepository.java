package com.quizapp.question_service.repository;

import com.quizapp.question_service.entity.Difficulty;
import com.quizapp.question_service.entity.Question;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Collection;
import java.util.List;

public interface QuestionRepository
        extends JpaRepository<Question, Long>, JpaSpecificationExecutor<Question> {

    @Override
    @EntityGraph(attributePaths = "topic")
    Page<Question> findAll(Specification<Question> spec, Pageable pageable);

    List<Question> findByIdIn(Collection<Long> ids);

    long countByTopicIdAndDifficulty(Long topicId, Difficulty difficulty);

    @Query(value = """
            SELECT id FROM question
            WHERE topic_id = :topicId AND difficulty = :difficulty
            ORDER BY random()
            LIMIT :count
            """, nativeQuery = true)
    List<Long> findRandomIds(@Param("topicId") Long topicId,
                             @Param("difficulty") String difficulty,
                             @Param("count") int count);
}