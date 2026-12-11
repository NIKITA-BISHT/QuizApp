import { useEffect, useState } from 'react';
import type { FormEvent } from 'react';
import { topicApi } from '../api/services';
import { getErrorMessage } from '../api/http';
import Loading from '../components/Loading';
import type { Topic } from '../types';

export default function AdminTopicsPage() {
    const [topics, setTopics] = useState<Topic[]>([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState('');
    const [name, setName] = useState('');
    const [description, setDescription] = useState('');
    const [saving, setSaving] = useState(false);
    const [reloadKey, setReloadKey] = useState(0);

    useEffect(() => {
        let cancelled = false;
        topicApi
            .list()
            .then((data) => {
                if (!cancelled) setTopics(data);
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
    }, [reloadKey]);

    const handleCreate = async (e: FormEvent) => {
        e.preventDefault();
        setError('');
        setSaving(true);
        try {
            await topicApi.create(name.trim(), description.trim());
            setName('');
            setDescription('');
            setReloadKey((k) => k + 1);
        } catch (err) {
            setError(getErrorMessage(err));
        } finally {
            setSaving(false);
        }
    };

    return (
        <>
            <h3 className="mb-3">Topics</h3>
            {error && <div className="alert alert-danger">{error}</div>}

            <div className="card shadow-sm mb-4">
                <div className="card-body">
                    <h5 className="mb-3">Add topic</h5>
                    <form onSubmit={handleCreate} className="row g-3">
                        <div className="col-md-4">
                            <input className="form-control" placeholder="Name" required maxLength={100} value={name}
                                   onChange={(e) => setName(e.target.value)} />
                        </div>
                        <div className="col-md-6">
                            <input className="form-control" placeholder="Description (optional)" maxLength={500}
                                   value={description} onChange={(e) => setDescription(e.target.value)} />
                        </div>
                        <div className="col-md-2">
                            <button className="btn btn-success w-100" disabled={saving}>Add</button>
                        </div>
                    </form>
                </div>
            </div>

            {loading ? (
                <Loading />
            ) : (
                <div className="table-responsive">
                    <table className="table table-striped bg-white shadow-sm">
                        <thead>
                        <tr><th>ID</th><th>Name</th><th>Description</th></tr>
                        </thead>
                        <tbody>
                        {topics.map((t) => (
                            <tr key={t.id}>
                                <td>{t.id}</td>
                                <td>{t.name}</td>
                                <td className="text-muted">{t.description}</td>
                            </tr>
                        ))}
                        </tbody>
                    </table>
                </div>
            )}
        </>
    );
}