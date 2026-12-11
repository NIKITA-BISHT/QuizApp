import { Navigate, Route, Routes } from 'react-router-dom';
import Layout from './components/Layout';
import ProtectedRoute from './components/ProtectedRoute';
import LandingPage from './pages/LandingPage';
import LoginPage from './pages/LoginPage';
import RegisterPage from './pages/RegisterPage';
import QuizzesPage from './pages/QuizzesPage';
import QuizDetailPage from './pages/QuizDetailPage';
import TakeQuizPage from './pages/TakeQuizPage';
import AttemptResultPage from './pages/AttemptResultPage';
import HistoryPage from './pages/HistoryPage';
import AdminQuestionsPage from './pages/AdminQuestionsPage';
import AdminTopicsPage from './pages/AdminTopicsPage';

export default function App() {
    return (
        <Routes>
            <Route element={<Layout />}>
                <Route path="/" element={<LandingPage />} />
                <Route path="/login" element={<LoginPage />} />
                <Route path="/register" element={<RegisterPage />} />

                <Route element={<ProtectedRoute />}>
                    <Route path="/quizzes" element={<QuizzesPage />} />
                    <Route path="/quizzes/:id" element={<QuizDetailPage />} />
                    <Route path="/quizzes/:id/take" element={<TakeQuizPage />} />
                    <Route path="/attempts/:id" element={<AttemptResultPage />} />
                    <Route path="/history" element={<HistoryPage />} />
                    <Route element={<ProtectedRoute adminOnly />}>
                        <Route path="/admin/questions" element={<AdminQuestionsPage />} />
                        <Route path="/admin/topics" element={<AdminTopicsPage />} />
                    </Route>
                </Route>

                <Route path="*" element={<Navigate to="/" replace />} />
            </Route>
        </Routes>
    );
}