export type Role = 'USER' | 'ADMIN';
export type Difficulty = 'EASY' | 'MEDIUM' | 'HARD';
export type AnswerOption = 'A' | 'B' | 'C' | 'D';

export interface User { id: number; name: string; email: string; role: Role; }
export interface AuthResponse { token: string; tokenType: string; expiresInSeconds: number; user: User; }

export interface Topic { id: number; name: string; description: string | null; }

export interface Question {
    id: number; topicId: number; topicName: string; questionText: string;
    optionA: string; optionB: string; optionC: string; optionD: string;
    correctOption: AnswerOption; difficulty: Difficulty; explanation: string | null;
    createdAt: string; updatedAt: string;
}
export interface QuestionRequest {
    topicId: number; questionText: string;
    optionA: string; optionB: string; optionC: string; optionD: string;
    correctOption: AnswerOption; difficulty: Difficulty; explanation: string;
}
export interface PageResponse<T> {
    content: T[]; page: number; size: number; totalElements: number; totalPages: number;
}

export interface Quiz {
    id: number; title: string; topicId: number; topicName: string; difficulty: Difficulty;
    questionCount: number; createdByName: string; createdAt: string;
}
export interface CreateQuizRequest {
    title: string; topicId: number; difficulty: Difficulty; questionCount: number;
}
export interface QuizQuestion {
    id: number; questionText: string; optionA: string; optionB: string; optionC: string; optionD: string;
}
export interface AnswerItem { questionId: number; selectedOption: AnswerOption | null; }

export interface AttemptAnswer {
    questionId: number; questionText: string;
    optionA: string; optionB: string; optionC: string; optionD: string;
    selectedOption: AnswerOption | null; correctOption: AnswerOption;
    correct: boolean; explanation: string | null;
}
export interface Attempt {
    id: number; quizId: number; quizTitle: string; userName: string;
    correctCount: number; totalQuestions: number; percentage: number; submittedAt: string;
    answers: AttemptAnswer[];
}
export interface AttemptSummary {
    id: number; quizId: number; quizTitle: string; userName: string;
    correctCount: number; totalQuestions: number; percentage: number; submittedAt: string;
}
export interface LeaderboardEntry {
    rank: number; userName: string; correctCount: number; totalQuestions: number;
    percentage: number; submittedAt: string;
}