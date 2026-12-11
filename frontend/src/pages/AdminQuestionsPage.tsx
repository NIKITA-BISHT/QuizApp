import { useEffect, useState } from 'react';
import type { FormEvent } from 'react';
import { questionApi, topicApi } from '../api/services';
import { getErrorMessage } from '../api/http';
import DifficultyBadge from '../components/DifficultyBadge';
import Loading from '../components/Loading';
import QuestionForm from '../components/QuestionForm';
import type { Difficulty, PageResponse, Question, Topic } from '../types';

const PAGE_SIZE = 10;

export default function AdminQuestionsPage() {
    const [topics, setTopics] = useState<Topic[]>([]);
    const [data, setData] = useState<PageResponse<Question> | null>(null);
    const [filterTopic, setFilterTopic] = useState<number | undefined>(undefined);
    const [filterDifficulty, setFilterDifficulty] = useState<Difficulty | undefined>(undefined);
    const [keywordInput, setKeywordInput] = useState('');
    const [keyword, setKeyword] = useState('');
    const [page, setPage] = useState(0);
    const [reloadKey, setReloadKey] = useState(0);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState('');
    const [editing, setEditing] = useState<Question | 'new' | null>(null);

    useEffect(() => {
        topicApi.list().then(setTopics).catch((e) => setError(getErrorMessage(e)));
    }, []);

    useEffect(() => {
        let cancelled = false;
        questionApi
            .list({
                topicId: filterTopic,
                difficulty: filterDifficulty,
                keyword: keyword || undefined,
                page,
                size: PAGE_SIZE,
            })
            .then((res) => {
                if (!cancelled) {
                    setData(res);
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
    }, [filterTopic, filterDifficulty, keyword, page, reloadKey]);

    const handleSearch = (e: FormEvent) => {
        e.preventDefault();
        setPage(0);
        setKeyword(keywordInput.trim());
    };

    const handleDelete = async (q: Question) => {
        if (!window.confirm(`Delete question #${q.id}?`)) return;
        try {
            await questionApi.remove(q.id);
            if (data && data.content.length === 1 && page > 0) {
                setPage(page - 1);
            } else {
                setReloadKey((k) => k + 1);
            }
        } catch (e) {
            setError(getErrorMessage(e));
        }
    };

    const startEdit = (value: Question | 'new') => {
        setEditing(value);
        window.scrollTo({ top: 0, behavior: 'smooth' });
    };

    return (
        <>
            <div className="d-flex justify-content-between align-items-center mb-3">
                <h3 className="mb-0">Question bank</h3>
                <button className="btn btn-primary" onClick={() => startEdit('new')}>+ Add question</button>
            </div>

            {editing && (
                <QuestionForm
                    key={editing === 'new' ? 'new' : editing.id}
                    topics={topics}
                    initial={editing === 'new' ? null : editing}
                    onSaved={() => {
                        setEditing(null);
                        setReloadKey((k) => k + 1);
                    }}
                    onCancel={() => setEditing(null)}
                />
            )}

            <form onSubmit={handleSearch} className="row g-2 mb-3">
                <div className="col-md-3">
                    <select className="form-select" value={filterTopic ?? ''}
                            onChange={(e) => {
                                setFilterTopic(e.target.value === '' ? undefined : Number(e.target.value));
                                setPage(0);
                            }}>
                        <option value="">All topics</option>
                        {topics.map((t) => (
                            <option key={t.id} value={t.id}>{t.name}</option>
                        ))}
                    </select>
                </div>
                <div className="col-md-2">
                    <select className="form-select" value={filterDifficulty ?? ''}
                            onChange={(e) => {
                                setFilterDifficulty(e.target.value === '' ? undefined : (e.target.value as Difficulty));
                                setPage(0);
                            }}>
                        <option value="">All levels</option>
                        <option value="EASY">Easy</option>
                        <option value="MEDIUM">Medium</option>
                        <option value="HARD">Hard</option>
                    </select>
                </div>
                <div className="col-md-5">
                    <input className="form-control" placeholder="Search question text..." value={keywordInput}
                           onChange={(e) => setKeywordInput(e.target.value)} />
                </div>
                <div className="col-md-2">
                    <button className="btn btn-outline-primary w-100">Search</button>
                </div>
            </form>

            {error && <div className="alert alert-danger">{error}</div>}

            {loading ? (
                <Loading />
            ) : !data || data.content.length === 0 ? (
                <p className="text-muted">No questions found.</p>
            ) : (
                <>
                    <div className="table-responsive">
                        <table className="table table-striped align-middle bg-white shadow-sm">
                            <thead>
                            <tr>
                                <th>ID</th><th>Question</th><th>Topic</th><th>Level</th><th>Answer</th><th />
                            </tr>
                            </thead>
                            <tbody>
                            {data.content.map((q) => (
                                <tr key={q.id}>
                                    <td>{q.id}</td>
                                    <td>{q.questionText.length > 80 ? q.questionText.slice(0, 80) + '...' : q.questionText}</td>
                                    <td>{q.topicName}</td>
                                    <td><DifficultyBadge difficulty={q.difficulty} /></td>
                                    <td>{q.correctOption}</td>
                                    <td className="text-end text-nowrap">
                                        <button className="btn btn-sm btn-outline-primary me-2" onClick={() => startEdit(q)}>Edit</button>
                                        <button className="btn btn-sm btn-outline-danger" onClick={() => handleDelete(q)}>Delete</button>
                                    </td>
                                </tr>
                            ))}
                            </tbody>
                        </table>
                    </div>

                    <div className="d-flex justify-content-between align-items-center">
            <span className="text-muted">
              Page {data.page + 1} of {Math.max(data.totalPages, 1)} · {data.totalElements} questions
            </span>
                        <div className="btn-group">
                            <button className="btn btn-outline-secondary" disabled={page === 0}
                                    onClick={() => setPage(page - 1)}>Previous</button>
                            <button className="btn btn-outline-secondary" disabled={page + 1 >= data.totalPages}
                                    onClick={() => setPage(page + 1)}>Next</button>
                        </div>
                    </div>
                </>
            )}
        </>
    );
}