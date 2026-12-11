import { authHttp, questionHttp, quizHttp } from './http';
import type {
    AnswerItem, Attempt, AttemptSummary, AuthResponse, CreateQuizRequest, Difficulty,
    LeaderboardEntry, PageResponse, Question, QuestionRequest, Quiz, QuizQuestion, Topic, User,
} from '../types';

export const authApi = {
    register: (name: string, email: string, password: string) =>
        authHttp.post<AuthResponse>('/api/auth/register', { name, email, password }).then((r) => r.data),
    login: (email: string, password: string) =>
        authHttp.post<AuthResponse>('/api/auth/login', { email, password }).then((r) => r.data),
    me: () => authHttp.get<User>('/api/auth/me').then((r) => r.data),
};

export const topicApi = {
    list: () => questionHttp.get<Topic[]>('/api/topics').then((r) => r.data),
    create: (name: string, description: string) =>
        questionHttp.post<Topic>('/api/topics', { name, description }).then((r) => r.data),
};

export interface QuestionFilters {
    topicId?: number;
    difficulty?: Difficulty;
    keyword?: string;
    page?: number;
    size?: number;
}

export const questionApi = {
    list: (params: QuestionFilters) =>
        questionHttp.get<PageResponse<Question>>('/api/questions', { params }).then((r) => r.data),
    create: (body: QuestionRequest) =>
        questionHttp.post<Question>('/api/questions', body).then((r) => r.data),
    update: (id: number, body: QuestionRequest) =>
        questionHttp.put<Question>(`/api/questions/${id}`, body).then((r) => r.data),
    remove: (id: number) => questionHttp.delete(`/api/questions/${id}`),
};

export const quizApi = {
    list: (topicId?: number) =>
        quizHttp.get<Quiz[]>('/api/quizzes', { params: { topicId } }).then((r) => r.data),
    get: (id: number) => quizHttp.get<Quiz>(`/api/quizzes/${id}`).then((r) => r.data),
    create: (body: CreateQuizRequest) => quizHttp.post<Quiz>('/api/quizzes', body).then((r) => r.data),
    questions: (id: number) =>
        quizHttp.get<QuizQuestion[]>(`/api/quizzes/${id}/questions`).then((r) => r.data),
    submit: (id: number, answers: AnswerItem[]) =>
        quizHttp.post<Attempt>(`/api/quizzes/${id}/submit`, { answers }).then((r) => r.data),
    leaderboard: (id: number) =>
        quizHttp.get<LeaderboardEntry[]>(`/api/quizzes/${id}/leaderboard`).then((r) => r.data),
    remove: (id: number) => quizHttp.delete(`/api/quizzes/${id}`),
};

export const attemptApi = {
    mine: () => quizHttp.get<AttemptSummary[]>('/api/attempts/me').then((r) => r.data),
    get: (id: number) => quizHttp.get<Attempt>(`/api/attempts/${id}`).then((r) => r.data),
};