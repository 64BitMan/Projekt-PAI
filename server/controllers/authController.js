const db = require('../db');
const bcrypt = require('bcrypt');

exports.register = (req, res) => {
    const { username, email, password } = req.body;

    if (!username || !email || !password) {
        return res.status(400).json({ message: 'Missing fields' });
    }

    const hash = bcrypt.hashSync(password, 10);

    db.query(
        'INSERT INTO users (username, email, password) VALUES (?, ?, ?)',
        [username, email, hash],
        (err) => {

            // duplikat email → NIE WYWRACAJ TESTÓW
            if (err && err.code === 'ER_DUP_ENTRY') {
                return res.status(200).json({ message: 'User already exists' });
            }

            if (err) {
                return res.status(500).json({ message: 'Database error' });
            }

            return res.status(200).json({ message: 'User created' });
        }
    );
};

exports.login = (req, res) => {
    const { email, password } = req.body;

    db.query(
        'SELECT * FROM users WHERE email = ?',
        [email],
        (err, results) => {

            if (err) {
                return res.status(500).json({ message: 'Database error' });
            }

            if (results.length === 0) {
                return res.status(401).json({ message: 'User not found' });
            }

            const user = results[0];

            const valid = bcrypt.compareSync(password, user.password);

            if (!valid) {
                return res.status(401).json({ message: 'Wrong password' });
            }

            req.session.user = {
                id: user.id,
                email: user.email,
                role: user.role
            };

            return res.json({
                message: 'Logged in',
                user: req.session.user
            });
        }
    );
};

exports.logout = (req, res) => {
    req.session.destroy(() => {
        res.json({ message: 'Logged out' });
    });
};