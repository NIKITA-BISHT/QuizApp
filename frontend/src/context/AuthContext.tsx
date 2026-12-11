import { createContext, useCallback, useContext, useEffect, useMemo, useState } from 'react';
import type { ReactNode } from 'react';
import { authApi } from '../api/services';
import { tokenStorage } from '../api/http';
import type { User } from '../types';

interface AuthContextValue {
    user: User | null;
    ready: boolean;
    login: (email: string, password: string) => Promise<void>;
    register: (name: string, email: string, password: string) => Promise<void>;
    logout: () => void;
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined);

export function AuthProvider({ children }: { children: ReactNode }) {
    const [user, setUser] = useState<User | null>(null);
    const [ready, setReady] = useState(false);

    // Restore the session when the page loads
    useEffect(() => {
        if (!tokenStorage.get()) {
            setReady(true);
            return;
        }
        authApi
            .me()
            .then(setUser)
            .catch(() => tokenStorage.clear())
            .finally(() => setReady(true));
    }, []);

    const login = useCallback(async (email: string, password: string) => {
        const res = await authApi.login(email, password);
        tokenStorage.set(res.token);
        setUser(res.user);
    }, []);

    const register = useCallback(async (name: string, email: string, password: string) => {
        const res = await authApi.register(name, email, password);
        tokenStorage.set(res.token);
        setUser(res.user);
    }, []);

    const logout = useCallback(() => {
        tokenStorage.clear();
        setUser(null);
    }, []);

    const value = useMemo(
        () => ({ user, ready, login, register, logout }),
        [user, ready, login, register, logout],
    );

    return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export function useAuth(): AuthContextValue {
    const ctx = useContext(AuthContext);
    if (!ctx) {
        throw new Error('useAuth must be used inside AuthProvider');
    }
    return ctx;
}