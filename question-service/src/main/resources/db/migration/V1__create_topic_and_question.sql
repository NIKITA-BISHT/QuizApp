CREATE TABLE topic (
                       id          BIGSERIAL PRIMARY KEY,
                       name        VARCHAR(100) NOT NULL UNIQUE,
                       description VARCHAR(500)
);

CREATE TABLE question (
                          id             BIGSERIAL PRIMARY KEY,
                          topic_id       BIGINT NOT NULL REFERENCES topic(id),
                          question_text  VARCHAR(1000) NOT NULL,
                          option_a       VARCHAR(500) NOT NULL,
                          option_b       VARCHAR(500) NOT NULL,
                          option_c       VARCHAR(500) NOT NULL,
                          option_d       VARCHAR(500) NOT NULL,
                          correct_option VARCHAR(1) NOT NULL CHECK (correct_option IN ('A','B','C','D')),
                          difficulty     VARCHAR(10) NOT NULL CHECK (difficulty IN ('EASY','MEDIUM','HARD')),
                          explanation    VARCHAR(1000),
                          created_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
                          updated_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_question_topic_difficulty ON question(topic_id, difficulty);
