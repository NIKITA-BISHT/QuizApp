package com.quizapp.quiz_service.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "attempt_answer")
@Getter
@Setter
@NoArgsConstructor
public class AttemptAnswer {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "attempt_id")
    private Attempt attempt;

    @Column(nullable = false)
    private int sortOrder;

    @Column(nullable = false)
    private Long questionId;

    @Column(nullable = false, length = 1000)
    private String questionText;

    @Column(name = "option_a", nullable = false, length = 500) private String optionA;
    @Column(name = "option_b", nullable = false, length = 500) private String optionB;
    @Column(name = "option_c", nullable = false, length = 500) private String optionC;
    @Column(name = "option_d", nullable = false, length = 500) private String optionD;

    @Enumerated(EnumType.STRING)
    private AnswerOption selectedOption;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private AnswerOption correctOption;

    @Column(name = "is_correct", nullable = false)
    private boolean correct;

    @Column(length = 1000)
    private String explanation;
}