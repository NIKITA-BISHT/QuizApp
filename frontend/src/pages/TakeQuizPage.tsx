import { useEffect, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { quizApi } from '../api/services';
import { getErrorMessage } from '../api/http';
import Loading from '../components/Loading';
import { optionList } from '../utils';
import type { AnswerItem, AnswerOption, QuizQuestion } from '../types';

export default function TakeQuizPage() {
    const { id } = useParams();
    const quizId = Number(id);
    const navigate = useNavigate();
    const [questions, setQuestions] = useState<QuizQuestion[]>([]);
    const [answers, setAnswers] = useState<Record<number, AnswerOption>>({});
    const [index, setIndex] = useState(0);
    const [loading, setLoading] = useState(true);
    const [submitting, setSubmitting] = useState(false);
    const [error, setError] = useState('');

    useEffect(() => {
        let cancelled = false;
        quizApi
            .questions(quizId)
            .then((data) => {
                if (!cancelled) setQuestions(data);
            })
            .catch((e) => {
                if (!cancelled) setError(getErrorMessage(e));
            })
            .finally(() => {
                if (!cancelled) setLoading(false);
            });
        return () => {
            cancelled = true;
        };
    }, [quizId]);

    const answeredCount = Object.keys(answers).length;

    const handleSubmit = async () => {
        const unanswered = questions.length - answeredCount;
        if (unanswered > 0 && !window.confirm(`You have ${unanswered} unanswered question(s). Submit anyway?`)) {
            return;
        }
        setSubmitting(true);
        setError('');
        try {
            const payload: AnswerItem[] = questions.map((q) => ({
                questionId: q.id,
                selectedOption: answers[q.id] ?? null,
            }));
            const attempt = await quizApi.submit(quizId, payload);
            navigate(`/attempts/${attempt.id}`, { replace: true });
        } catch (err) {
            setError(getErrorMessage(err));
            setSubmitting(false);
        }
    };

    if (loading) return <Loading />;

    const current = questions[index];
    if (!current) {
        return (
            <>
                <div className="alert alert-warning">{error || 'This quiz has no questions.'}</div>
                <Link to={`/quizzes/${quizId}`}>Back to quiz</Link>
            </>
        );
    }

    return (
        <div className="mx-auto" style={{ maxWidth: 760 }}>
            <div className="d-flex justify-content-between mb-1">
                <span className="text-muted">Question {index + 1} of {questions.length}</span>
                <span className="text-muted">{answeredCount} answered</span>
            </div>
            <div className="progress mb-3" style={{ height: 8 }}>
                <div className="progress-bar" style={{ width: `${(answeredCount / questions.length) * 100}%` }} />
            </div>

            <div className="d-flex flex-wrap gap-2 mb-3">
                {questions.map((q, i) => (
                    <button
                        key={q.id}
                        type="button"
                        className={`btn btn-sm ${i === index ? 'btn-primary' : answers[q.id] ? 'btn-success' : 'btn-outline-secondary'}`}
                        onClick={() => setIndex(i)}
                    >
                        {i + 1}
                    </button>
                ))}
            </div>

            {error && <div className="alert alert-danger">{error}</div>}

            <div className="card shadow-sm">
                <div className="card-body">
                    <h5 className="mb-4">{current.questionText}</h5>
                    <div className="list-group">
                        {optionList(current).map((opt) => (
                            <button
                                key={opt.key}
                                type="button"
                                className={`list-group-item list-group-item-action ${answers[current.id] === opt.key ? 'active' : ''}`}
                                onClick={() => setAnswers((prev) => ({ ...prev, [current.id]: opt.key }))}
                            >
                                <strong className="me-2">{opt.key}.</strong>
                                {opt.text}
                            </button>
                        ))}
                    </div>
                </div>
            </div>

            <div className="d-flex justify-content-between mt-3">
                <button className="btn btn-outline-secondary" disabled={index === 0}
                        onClick={() => setIndex(index - 1)}>
                    Previous
                </button>
                {index < questions.length - 1 ? (
                    <button className="btn btn-primary" onClick={() => setIndex(index + 1)}>Next</button>
                ) : (
                    <button className="btn btn-success" disabled={submitting} onClick={handleSubmit}>
                        {submitting ? 'Submitting...' : 'Submit quiz'}
                    </button>
                )}
            </div>
        </div>
    );
}