import { useEffect, useState } from 'react';
import { Link, useParams } from 'react-router-dom';
import { attemptApi } from '../api/services';
import { getErrorMessage } from '../api/http';
import Loading from '../components/Loading';
import { formatDate, optionList } from '../utils';
import type { Attempt } from '../types';

export default function AttemptResultPage() {
    const { id } = useParams();
    const attemptId = Number(id);
    const [attempt, setAttempt] = useState<Attempt | null>(null);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState('');

    useEffect(() => {
        let cancelled = false;
        attemptApi
            .get(attemptId)
            .then((data) => {
                if (!cancelled) setAttempt(data);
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
    }, [attemptId]);

    if (loading) return <Loading />;
    if (!attempt) {
        return (
            <>
                <div className="alert alert-danger">{error || 'Result not found'}</div>
                <Link to="/history">Back to history</Link>
            </>
        );
    }

    const percent = Math.round(attempt.percentage);
    const tone = percent >= 70 ? 'success' : percent >= 40 ? 'warning' : 'danger';

    return (
        <div className="mx-auto" style={{ maxWidth: 800 }}>
            <div className={`card border-${tone} shadow-sm mb-4`}>
                <div className="card-body text-center">
                    <h4>{attempt.quizTitle}</h4>
                    <div className={`display-3 fw-bold text-${tone}`}>{percent}%</div>
                    <p className="lead mb-1">{attempt.correctCount} of {attempt.totalQuestions} correct</p>
                    <p className="text-muted">{attempt.userName} · {formatDate(attempt.submittedAt)}</p>
                    <Link className="btn btn-primary me-2" to={`/quizzes/${attempt.quizId}/take`}>Try again</Link>
                    <Link className="btn btn-outline-secondary me-2" to={`/quizzes/${attempt.quizId}`}>Leaderboard</Link>
                    <Link className="btn btn-outline-secondary" to="/history">My history</Link>
                </div>
            </div>

            <h5 className="mb-3">Review</h5>
            {attempt.answers.map((a, i) => (
                <div className="card shadow-sm mb-3" key={a.questionId}>
                    <div className="card-body">
                        <div className="d-flex justify-content-between mb-2">
                            <strong>Question {i + 1}</strong>
                            {a.selectedOption === null ? (
                                <span className="badge bg-secondary">Skipped</span>
                            ) : a.correct ? (
                                <span className="badge bg-success">Correct</span>
                            ) : (
                                <span className="badge bg-danger">Incorrect</span>
                            )}
                        </div>
                        <p className="fw-semibold">{a.questionText}</p>
                        <ul className="list-group mb-2">
                            {optionList(a).map((opt) => {
                                const isCorrect = opt.key === a.correctOption;
                                const isSelected = opt.key === a.selectedOption;
                                const tint = isCorrect ? 'list-group-item-success' : isSelected ? 'list-group-item-danger' : '';
                                return (
                                    <li key={opt.key} className={`list-group-item ${tint}`}>
                                        <strong className="me-2">{opt.key}.</strong>
                                        {opt.text}
                                        {isCorrect && <span className="badge bg-success ms-2">Correct answer</span>}
                                        {isSelected && !isCorrect && <span className="badge bg-danger ms-2">Your answer</span>}
                                        {isSelected && isCorrect && <span className="badge bg-secondary ms-2">Your answer</span>}
                                    </li>
                                );
                            })}
                        </ul>
                        {a.explanation && <div className="alert alert-info mb-0">{a.explanation}</div>}
                    </div>
                </div>
            ))}
        </div>
    );
}