import type { AnswerOption } from './types';

export function formatDate(iso: string): string {
    return new Date(iso).toLocaleString();
}

export interface OptionItem {
    key: AnswerOption;
    text: string;
}

export function optionList(q: {
    optionA: string;
    optionB: string;
    optionC: string;
    optionD: string;
}): OptionItem[] {
    return [
        { key: 'A', text: q.optionA },
        { key: 'B', text: q.optionB },
        { key: 'C', text: q.optionC },
        { key: 'D', text: q.optionD },
    ];
}