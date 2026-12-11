import axios from 'axios';
import type { AxiosInstance } from 'axios';

const TOKEN_KEY = 'quiz_token';

export const tokenStorage = {
    get: () => localStorage.getItem(TOKEN_KEY),
    set: (token: string) => localStorage.setItem(TOKEN_KEY, token),
    clear: () => localStorage.removeItem(TOKEN_KEY),
};

function createClient(baseURL: string): AxiosInstance {
    const client = axios.create({ baseURL });

    client.interceptors.request.use((config) => {
        const token = tokenStorage.get();
        if (token) {
            config.headers.Authorization = `Bearer ${token}`;
        }
        return config;
    });

    client.interceptors.response.use(
        (response) => response,
        (error) => {
            // An expired or invalid token: drop it and send the user to login
            if (axios.isAxiosError(error) && error.response?.status === 401 && tokenStorage.get()) {
                tokenStorage.clear();
                window.location.href = '/login';
            }
            return Promise.reject(error);
        },
    );
    return client;
}

export const authHttp = createClient(import.meta.env.VITE_AUTH_URL);
export const questionHttp = createClient(import.meta.env.VITE_QUESTION_URL);
export const quizHttp = createClient(import.meta.env.VITE_QUIZ_URL);

export function getErrorMessage(error: unknown): string {
    if (axios.isAxiosError(error)) {
        if (!error.response) {
            return 'Cannot reach the server. Please try again.';
        }
        const data = error.response.data as
            | { message?: string; fieldErrors?: { field: string; message: string }[] }
            | undefined;
        if (data?.fieldErrors?.length) {
            return data.fieldErrors.map((f) => `${f.field}: ${f.message}`).join(', ');
        }
        if (data?.message) {
            return data.message;
        }
        if (error.response.status === 403) {
            return 'You do not have permission to do that.';
        }

        return `Request failed (HTTP ${error.response.status}). Check the browser console.`;
    }
    return 'Something went wrong. Please try again.';
}