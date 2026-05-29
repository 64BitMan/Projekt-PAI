const bcrypt = require('bcrypt');
const db = require('../db');

exports.register = async (req, res) => {
    const { username, email, password } = req.body;

    if (!username || !email || !password) {
        return res.status(400).json({
            message: 'All fields are required'
        });
    }

    const hashedPassword = await bcrypt.hash(password, 10);

    const sql = `
        INSERT INTO users(username, email, password)
        VALUES (?, ?, ?)
    `;

    db.query(sql, [username, email, hashedPassword], (err) => {
        if (err) {
            return res.status(500).json(err);
        }

        res.status(201).json({
            message: 'User registered'
        });
    });
};

exports.login = (req, res) => {
    const { email, password } = req.body;

    const sql = 'SELECT * FROM users WHERE email = ?';

    db.query(sql, [email], async (err, result) => {
        if (err) {
            return res.status(500).json(err);
        }

        if (result.length === 0) {
            return res.status(404).json({
                message: 'User not found'
            });
        }

        const user = result[0];

        const isMatch = await bcrypt.compare(password, user.password);

        if (!isMatch) {
            return res.status(401).json({
                message: 'Invalid password'
            });
        }

        req.session.user = {
            id: user.id,
            role: user.role
        };

        res.json({
            message: 'Logged in',
            user: req.session.user
        });
    });
};

exports.logout = (req, res) => {
    req.session.destroy();

    res.json({
        message: 'Logged out'
    });
};