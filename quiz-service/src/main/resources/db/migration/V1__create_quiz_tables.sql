CREATE TABLE quiz (
                      id                 BIGSERIAL PRIMARY KEY,
                      title              VARCHAR(100) NOT NULL,
                      topic_id           BIGINT       NOT NULL,
                      topic_name         VARCHAR(100) NOT NULL,
                      difficulty         VARCHAR(10)  NOT NULL CHECK (difficulty IN ('EASY', 'MEDIUM', 'HARD')),
                      question_count     INT          NOT NULL CHECK (question_count BETWEEN 5 AND 30),
                      created_by_user_id BIGINT       NOT NULL,
                      created_by_name    VARCHAR(100) NOT NULL,
                      created_at         TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE quiz_question (
                               quiz_id     BIGINT NOT NULL REFERENCES quiz(id) ON DELETE CASCADE,
                               sort_order  INT    NOT NULL,
                               question_id BIGINT NOT NULL,
                               PRIMARY KEY (quiz_id, sort_order)
);

CREATE TABLE attempt (
                         id              BIGSERIAL PRIMARY KEY,
                         quiz_id         BIGINT       NOT NULL REFERENCES quiz(id) ON DELETE CASCADE,
                         user_id         BIGINT       NOT NULL,
                         user_name       VARCHAR(100) NOT NULL,
                         correct_count   INT          NOT NULL,
                         total_questions INT          NOT NULL,
                         percentage      NUMERIC(5,2) NOT NULL,
                         submitted_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE INDEX idx_attempt_leaderboard ON attempt (quiz_id, correct_count DESC, submitted_at);
CREATE INDEX idx_attempt_user ON attempt (user_id, submitted_at DESC);

CREATE TABLE attempt_answer (
                                id              BIGSERIAL PRIMARY KEY,
                                attempt_id      BIGINT        NOT NULL REFERENCES attempt(id) ON DELETE CASCADE,
                                sort_order      INT           NOT NULL,
                                question_id     BIGINT        NOT NULL,
                                question_text   VARCHAR(1000) NOT NULL,
                                option_a        VARCHAR(500)  NOT NULL,
                                option_b        VARCHAR(500)  NOT NULL,
                                option_c        VARCHAR(500)  NOT NULL,
                                option_d        VARCHAR(500)  NOT NULL,
                                selected_option VARCHAR(2),
                                correct_option  VARCHAR(2)    NOT NULL,
                                is_correct      BOOLEAN       NOT NULL,
                                explanation     VARCHAR(1000)
);