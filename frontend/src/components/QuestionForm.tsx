import { useState } from 'react';
import type { FormEvent } from 'react';
import { questionApi } from '../api/services';
import { getErrorMessage } from '../api/http';
import type { AnswerOption, Difficulty, Question, QuestionRequest, Topic } from '../types';

interface Props {
    topics: Topic[];
    initial: Question | null;
    onSaved: () => void;
    onCancel: () => void;
}

const optionFields = [
    ['A', 'optionA'],
    ['B', 'optionB'],
    ['C', 'optionC'],
    ['D', 'optionD'],
] as const;

const answerKeys: AnswerOption[] = ['A', 'B', 'C', 'D'];

export default function QuestionForm({ topics, initial, onSaved, onCancel }: Props) {
    const [form, setForm] = useState<QuestionRequest>({
        topicId: initial?.topicId ?? topics[0]?.id ?? 0,
        questionText: initial?.questionText ?? '',
        optionA: initial?.optionA ?? '',
        optionB: initial?.optionB ?? '',
        optionC: initial?.optionC ?? '',
        optionD: initial?.optionD ?? '',
        correctOption: initial?.correctOption ?? 'A',
        difficulty: initial?.difficulty ?? 'EASY',
        explanation: initial?.explanation ?? '',
    });
    const [saving, setSaving] = useState(false);
    const [error, setError] = useState('');

    const set = <K extends keyof QuestionRequest>(key: K, value: QuestionRequest[K]) =>
        setForm((f) => ({ ...f, [key]: value }));

    const handleSubmit = async (e: FormEvent) => {
        e.preventDefault();
        setError('');
        setSaving(true);
        try {
            if (initial) {
                await questionApi.update(initial.id, form);
            } else {
                await questionApi.create(form);
            }
            onSaved();
        } catch (err) {
            setError(getErrorMessage(err));
            setSaving(false);
        }
    };

    return (
        <div className="card shadow-sm mb-4">
            <div className="card-body">
                <h5 className="mb-3">{initial ? `Edit question #${initial.id}` : 'New question'}</h5>
                {error && <div className="alert alert-danger">{error}</div>}
                <form onSubmit={handleSubmit} className="row g-3">
                    <div className="col-md-6">
                        <label className="form-label">Topic</label>
                        <select className="form-select" required value={form.topicId}
                                onChange={(e) => set('topicId', Number(e.target.value))}>
                            {topics.map((t) => (
                                <option key={t.id} value={t.id}>{t.name}</option>
                            ))}
                        </select>
                    </div>
                    <div className="col-md-6">
                        <label className="form-label">Difficulty</label>
                        <select className="form-select" value={form.difficulty}
                                onChange={(e) => set('difficulty', e.target.value as Difficulty)}>
                            <option value="EASY">Easy</option>
                            <option value="MEDIUM">Medium</option>
                            <option value="HARD">Hard</option>
                        </select>
                    </div>
                    <div className="col-12">
                        <label className="form-label">Question</label>
                        <textarea className="form-control" rows={2} required maxLength={1000} value={form.questionText}
                                  onChange={(e) => set('questionText', e.target.value)} />
                    </div>
                    {optionFields.map(([key, field]) => (
                        <div className="col-md-6" key={key}>
                            <label className="form-label">Option {key}</label>
                            <input className="form-control" required maxLength={500} value={form[field]}
                                   onChange={(e) => set(field, e.target.value)} />
                        </div>
                    ))}
                    <div className="col-12">
                        <label className="form-label d-block">Correct answer</label>
                        {answerKeys.map((k) => (
                            <div className="form-check form-check-inline" key={k}>
                                <input className="form-check-input" type="radio" id={`correct-${k}`} name="correctOption"
                                       checked={form.correctOption === k} onChange={() => set('correctOption', k)} />
                                <label className="form-check-label" htmlFor={`correct-${k}`}>{k}</label>
                            </div>
                        ))}
                    </div>
                    <div className="col-12">
                        <label className="form-label">Explanation (optional)</label>
                        <textarea className="form-control" rows={2} maxLength={1000} value={form.explanation}
                                  onChange={(e) => set('explanation', e.target.value)} />
                    </div>
                    <div className="col-12 d-flex gap-2">
                        <button className="btn btn-success" disabled={saving || topics.length === 0}>
                            {saving ? 'Saving...' : 'Save'}
                        </button>
                        <button type="button" className="btn btn-outline-secondary" onClick={onCancel}>Cancel</button>
                    </div>
                </form>
            </div>
        </div>
    );
}