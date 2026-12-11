import { useEffect, useState } from 'react';
import type { FormEvent } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { quizApi, topicApi } from '../api/services';
import { getErrorMessage } from '../api/http';
import DifficultyBadge from '../components/DifficultyBadge';
import Loading from '../components/Loading.tsx';
import { formatDate } from '../utils';
import type { Difficulty, Quiz, Topic } from '../types';

export default function QuizzesPage() {
    const navigate = useNavigate();
    const [topics, setTopics] = useState<Topic[]>([]);
    const [quizzes, setQuizzes] = useState<Quiz[]>([]);
    const [filterTopic, setFilterTopic] = useState<number | undefined>(undefined);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState('');

    const [showForm, setShowForm] = useState(false);
    const [title, setTitle] = useState('');
    const [topicId, setTopicId] = useState<number | ''>('');
    const [difficulty, setDifficulty] = useState<Difficulty>('EASY');
    const [questionCount, setQuestionCount] = useState(5);
    const [creating, setCreating] = useState(false);
    const [formError, setFormError] = useState('');

    useEffect(() => {
        topicApi.list().then(setTopics).catch((e) => setError(getErrorMessage(e)));
    }, []);

    useEffect(() => {
        let cancelled = false;
        quizApi
            .list(filterTopic)
            .then((data) => {
                if (!cancelled) {
                    setQuizzes(data);
                    setError('');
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
    }, [filterTopic]);

    const handleCreate = async (e: FormEvent) => {
        e.preventDefault();
        if (topicId === '') {
            setFormError('Please choose a topic');
            return;
        }
        setFormError('');
        setCreating(true);
        try {
            const quiz = await quizApi.create({ title, topicId, difficulty, questionCount });
            navigate(`/quizzes/${quiz.id}`);
        } catch (err) {
            setFormError(getErrorMessage(err));
            setCreating(false);
        }
    };

    return (
        <>
            <div className="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                <h3 className="mb-0">Quizzes</h3>
                <button className="btn btn-primary" onClick={() => setShowForm(!showForm)}>
                    {showForm ? 'Close' : '+ Create quiz'}
                </button>
            </div>

            {showForm && (
                <div className="card shadow-sm mb-4">
                    <div className="card-body">
                        <h5 className="mb-3">New quiz</h5>
                        {formError && <div className="alert alert-danger">{formError}</div>}
                        <form onSubmit={handleCreate} className="row g-3">
                            <div className="col-md-6">
                                <label className="form-label">Title</label>
                                <input className="form-control" required minLength={3} maxLength={100} value={title}
                                       onChange={(e) => setTitle(e.target.value)} />
                            </div>
                            <div className="col-md-6">
                                <label className="form-label">Topic</label>
                                <select className="form-select" required value={topicId}
                                        onChange={(e) => setTopicId(e.target.value === '' ? '' : Number(e.target.value))}>
                                    <option value="">Choose a topic...</option>
                                    {topics.map((t) => (
                                        <option key={t.id} value={t.id}>{t.name}</option>
                                    ))}
                                </select>
                            </div>
                            <div className="col-md-6">
                                <label className="form-label">Difficulty</label>
                                <select className="form-select" value={difficulty}
                                        onChange={(e) => setDifficulty(e.target.value as Difficulty)}>
                                    <option value="EASY">Easy</option>
                                    <option value="MEDIUM">Medium</option>
                                    <option value="HARD">Hard</option>
                                </select>
                            </div>
                            <div className="col-md-6">
                                <label className="form-label">Number of questions</label>
                                <input className="form-control" type="number" min={5} max={10} required value={questionCount}
                                       onChange={(e) => setQuestionCount(Number(e.target.value))} />
                                <div className="form-text">Between 5 and 10.</div>
                            </div>
                            <div className="col-12">
                                <button className="btn btn-success" disabled={creating}>
                                    {creating ? 'Creating...' : 'Create quiz'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            )}

            <div className="mb-3" style={{ maxWidth: 320 }}>
                <select className="form-select" value={filterTopic ?? ''}
                        onChange={(e) => setFilterTopic(e.target.value === '' ? undefined : Number(e.target.value))}>
                    <option value="">All topics</option>
                    {topics.map((t) => (
                        <option key={t.id} value={t.id}>{t.name}</option>
                    ))}
                </select>
            </div>

            {error && <div className="alert alert-danger">{error}</div>}
            {loading ? (
                <Loading />
            ) : quizzes.length === 0 ? (
                <p className="text-muted">No quizzes yet. Create the first one!</p>
            ) : (
                <div className="row g-3">
                    {quizzes.map((q) => (
                        <div className="col-md-6 col-lg-4" key={q.id}>
                            <div className="card h-100 shadow-sm">
                                <div className="card-body d-flex flex-column">
                                    <div className="d-flex justify-content-between align-items-start">
                                        <h5 className="card-title">{q.title}</h5>
                                        <DifficultyBadge difficulty={q.difficulty} />
                                    </div>
                                    <p className="text-muted mb-1">{q.topicName} · {q.questionCount} questions</p>
                                    <p className="small text-muted">By {q.createdByName} · {formatDate(q.createdAt)}</p>
                                    <Link className="btn btn-outline-primary mt-auto" to={`/quizzes/${q.id}`}>Open</Link>
                                </div>
                            </div>
                        </div>
                    ))}
                </div>
            )}
        </>
    );
}