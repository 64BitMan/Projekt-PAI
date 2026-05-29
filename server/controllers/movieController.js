const db = require('../db');
const axios = require('axios');

exports.getMovies = (req, res) => {
    const sql = 'SELECT * FROM movies';

    db.query(sql, (err, results) => {
        if (err) {
            return res.status(500).json(err);
        }

        res.json(results);
    });
};


exports.addMovie = (req, res) => {
    const { title, description, genre, release_year, poster_url } = req.body;

    if (!title) {
        return res.status(400).json({
            message: 'Title is required'
        });
    }

    const sql = `
        INSERT INTO movies(title, description, genre, release_year, poster_url, created_by)
        VALUES (?, ?, ?, ?, ?, ?)
    `;

    db.query(
        sql,
        [title, description, genre, release_year, poster_url, req.session.user.id],
        (err) => {
            if (err) {
                return res.status(500).json(err);
            }

            res.status(201).json({
                message: 'Movie added'
            });
        }
    );
};

exports.deleteMovie = (req, res) => {
    const sql = 'DELETE FROM movies WHERE id = ?';

    db.query(sql, [req.params.id], (err) => {
        if (err) {
            return res.status(500).json(err);
        }

        res.json({
            message: 'Movie deleted'
        });
    });
};

exports.searchMovieFromAPI = async (req, res) => {
    try {
        const title = req.params.title;

        const response = await axios.get(
            `http://www.omdbapi.com/?apikey=${process.env.OMDB_API_KEY}&t=${title}`
        );

        res.json(response.data);
    } catch (error) {
        res.status(500).json({
            message: 'External API error'
        });
    }
};