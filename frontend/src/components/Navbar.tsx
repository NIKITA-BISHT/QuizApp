import { useState } from 'react';
import { Link, NavLink, useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';

const linkClass = ({ isActive }: { isActive: boolean }) =>
    'nav-link' + (isActive ? ' active' : '');

export default function Navbar() {
    const { user, logout } = useAuth();
    const navigate = useNavigate();
    const [open, setOpen] = useState(false);

    const handleLogout = () => {
        logout();
        setOpen(false);
        navigate('/');
    };

    return (
        <nav className="navbar navbar-expand-lg navbar-dark bg-dark">
            <div className="container">
                <Link className="navbar-brand fw-bold" to="/">
                    QuizApp
                </Link>

                <button
                    className="navbar-toggler"
                    type="button"
                    onClick={() => setOpen(!open)}
                >
                    <span className="navbar-toggler-icon" />
                </button>

                <div
                    className={`collapse navbar-collapse ${open ? 'show' : ''}`}
                    onClick={() => setOpen(false)}
                >
                    <ul className="navbar-nav me-auto">
                        <li className="nav-item">
                            <NavLink className={linkClass} to="/quizzes">
                                Quizzes
                            </NavLink>
                        </li>

                        {user && (
                            <li className="nav-item">
                                <NavLink className={linkClass} to="/history">
                                    My History
                                </NavLink>
                            </li>
                        )}

                        {user?.role === 'ADMIN' && (
                            <>
                                <li className="nav-item">
                                    <NavLink
                                        className={linkClass}
                                        to="/admin/questions"
                                    >
                                        Questions
                                    </NavLink>
                                </li>
                                <li className="nav-item">
                                    <NavLink
                                        className={linkClass}
                                        to="/admin/topics"
                                    >
                                        Topics
                                    </NavLink>
                                </li>
                            </>
                        )}
                    </ul>

                    <ul className="navbar-nav align-items-lg-center">
                        {user ? (
                            <>
                                <li className="nav-item">
                                    <span className="navbar-text me-lg-3">
                                        {user.name}{' '}
                                        {user.role === 'ADMIN' && (
                                            <span className="badge bg-warning text-dark">
                                                Admin
                                            </span>
                                        )}
                                    </span>
                                </li>

                                <li className="nav-item">
                                    <button
                                        className="btn btn-outline-light btn-sm"
                                        onClick={handleLogout}
                                    >
                                        Logout
                                    </button>
                                </li>
                            </>
                        ) : (
                            <>
                                <li className="nav-item">
                                    <NavLink className={linkClass} to="/login">
                                        Login
                                    </NavLink>
                                </li>

                                <li className="nav-item ms-lg-2">
                                    <Link
                                        className="btn btn-primary btn-sm"
                                        to="/register"
                                    >
                                        Sign up
                                    </Link>
                                </li>
                            </>
                        )}
                    </ul>
                </div>
            </div>
        </nav>
    );
}