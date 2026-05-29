const db = require('../db');

exports.addReview = (req, res) => {
    const { movie_id, rating, comment } = req.body;

    if (!movie_id || !rating) {
        return res.status(400).json({
            message: 'Movie and rating required'
        });
    }

    const sql = `
        INSERT INTO reviews(user_id, movie_id, rating, comment)
        VALUES (?, ?, ?, ?)
    `;

    db.query(
        sql,
        [req.session.user.id, movie_id, rating, comment],
        (err) => {
            if (err) {
                return res.status(500).json(err);
            }

            res.status(201).json({
                message: 'Review added'
            });
        }
    );
};