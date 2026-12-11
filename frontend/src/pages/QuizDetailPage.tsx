import { useEffect, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { quizApi } from '../api/services';
import { getErrorMessage } from '../api/http';
import { useAuth } from '../context/AuthContext';
import DifficultyBadge from '../components/DifficultyBadge';
import Loading from '../components/Loading.tsx';
import { formatDate } from '../utils';
import type { LeaderboardEntry, Quiz } from '../types';

export default function QuizDetailPage() {
    const { id } = useParams();
    const quizId = Number(id);
    const navigate = useNavigate();
    const { user } = useAuth();
    const [quiz, setQuiz] = useState<Quiz | null>(null);
    const [board, setBoard] = useState<LeaderboardEntry[]>([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState('');

    useEffect(() => {
        let cancelled = false;
        Promise.all([quizApi.get(quizId), quizApi.leaderboard(quizId)])
            .then(([q, b]) => {
                if (!cancelled) {
                    setQuiz(q);
                    setBoard(b);
                }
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

    const handleDelete = async () => {
        if (!window.confirm('Delete this quiz and all of its attempts?')) return;
        try {
            await quizApi.remove(quizId);
            navigate('/quizzes');
        } catch (e) {
            setError(getErrorMessage(e));
        }
    };

    if (loading) return <Loading />;
    if (!quiz) {
        return (
            <>
                <div className="alert alert-danger">{error || 'Quiz not found'}</div>
                <Link to="/quizzes">Back to quizzes</Link>
            </>
        );
    }

    return (
        <>
            <Link to="/quizzes" className="text-decoration-none">&larr; All quizzes</Link>
            <div className="card shadow-sm mt-3">
                <div className="card-body">
                    <div className="d-flex justify-content-between align-items-start flex-wrap gap-2">
                        <div>
                            <h3>{quiz.title}</h3>
                            <p className="text-muted mb-1">{quiz.topicName} · {quiz.questionCount} questions</p>
                            <p className="text-muted mb-0">Created by {quiz.createdByName} on {formatDate(quiz.createdAt)}</p>
                        </div>
                        <DifficultyBadge difficulty={quiz.difficulty} />
                    </div>
                    {error && <div className="alert alert-danger mt-3">{error}</div>}
                    <div className="mt-4 d-flex gap-2">
                        <Link className="btn btn-primary" to={`/quizzes/${quiz.id}/take`}>Start quiz</Link>
                        {user?.role === 'ADMIN' && (
                            <button className="btn btn-outline-danger" onClick={handleDelete}>Delete quiz</button>
                        )}
                    </div>
                </div>
            </div>

            <h5 className="mt-4">Leaderboard</h5>
            {board.length === 0 ? (
                <p className="text-muted">No attempts yet. Be the first!</p>
            ) : (
                <div className="table-responsive">
                    <table className="table table-striped bg-white shadow-sm">
                        <thead>
                        <tr><th>#</th><th>Name</th><th>Score</th><th>Percentage</th><th>Submitted</th></tr>
                        </thead>
                        <tbody>
                        {board.map((b) => (
                            <tr key={b.rank}>
                                <td>{b.rank}</td>
                                <td>{b.userName}</td>
                                <td>{b.correctCount} / {b.totalQuestions}</td>
                                <td>{Math.round(b.percentage)}%</td>
                                <td>{formatDate(b.submittedAt)}</td>
                            </tr>
                        ))}
                        </tbody>
                    </table>
                </div>
            )}
        </>
    );
}