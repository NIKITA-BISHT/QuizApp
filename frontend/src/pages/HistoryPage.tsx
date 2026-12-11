import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { attemptApi } from '../api/services';
import { getErrorMessage } from '../api/http';
import Loading from '../components/Loading';
import { formatDate } from '../utils';
import type { AttemptSummary } from '../types';

export default function HistoryPage() {
    const [attempts, setAttempts] = useState<AttemptSummary[]>([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState('');

    useEffect(() => {
        let cancelled = false;
        attemptApi
            .mine()
            .then((data) => {
                if (!cancelled) setAttempts(data);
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
    }, []);

    return (
        <>
            <h3 className="mb-3">My history</h3>
            {error && <div className="alert alert-danger">{error}</div>}
            {loading ? (
                <Loading />
            ) : attempts.length === 0 ? (
                <p className="text-muted">
                    You haven't taken any quizzes yet. <Link to="/quizzes">Find a quiz</Link>
                </p>
            ) : (
                <div className="table-responsive">
                    <table className="table table-striped table-hover bg-white shadow-sm">
                        <thead>
                        <tr><th>Quiz</th><th>Score</th><th>Percentage</th><th>Date</th><th /></tr>
                        </thead>
                        <tbody>
                        {attempts.map((a) => (
                            <tr key={a.id}>
                                <td>{a.quizTitle}</td>
                                <td>{a.correctCount} / {a.totalQuestions}</td>
                                <td>{Math.round(a.percentage)}%</td>
                                <td>{formatDate(a.submittedAt)}</td>
                                <td><Link to={`/attempts/${a.id}`}>View</Link></td>
                            </tr>
                        ))}
                        </tbody>
                    </table>
                </div>
            )}
        </>
    );
}