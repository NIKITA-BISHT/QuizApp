import { Link } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';

export default function LandingPage() {
    const { user } = useAuth();

    return (
        <>
            <section className="text-center py-5">
                <h1 className="display-4 fw-bold">Test your computer science knowledge</h1>
                <p className="lead text-muted mx-auto" style={{ maxWidth: 640 }}>
                    Take timed-free quizzes across ten core CS topics, see exactly where you went wrong,
                    and climb the leaderboard.
                </p>
                <div className="mt-4">
                    {user ? (
                        <Link className="btn btn-primary btn-lg" to="/quizzes">Go to quizzes</Link>
                    ) : (
                        <>
                            <Link className="btn btn-primary btn-lg me-2" to="/register">Create a free account</Link>
                            <Link className="btn btn-outline-secondary btn-lg" to="/login">Log in</Link>
                        </>
                    )}
                </div>
            </section>

            <section className="row g-4 py-4">
                {[
                    ['10 topics', 'Data structures, algorithms, operating systems, databases, networks and more.'],
                    ['Three difficulty levels', 'Start easy and work up to hard questions as you improve.'],
                    ['Detailed review', 'Every answer comes with an explanation, and your history is saved.'],
                ].map(([title, text]) => (
                    <div className="col-md-4" key={title}>
                        <div className="card h-100 shadow-sm">
                            <div className="card-body">
                                <h5 className="card-title">{title}</h5>
                                <p className="card-text text-muted">{text}</p>
                            </div>
                        </div>
                    </div>
                ))}
            </section>

            {!user && (
                <p className="text-center text-muted">Create an account to start taking quizzes.</p>
            )}
        </>
    );
}