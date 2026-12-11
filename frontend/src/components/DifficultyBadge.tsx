import type { Difficulty } from '../types';

const colors: Record<Difficulty, string> = {
    EASY: 'bg-success',
    MEDIUM: 'bg-warning text-dark',
    HARD: 'bg-danger',
};

export default function DifficultyBadge({ difficulty }: { difficulty: Difficulty }) {
    return <span className={`badge ${colors[difficulty]}`}>{difficulty}</span>;
}