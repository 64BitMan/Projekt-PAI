const express = require('express');
const router = express.Router();

const movieController = require('../controllers/movieController');
const authMiddleware = require('../middleware/authMiddleware');
const roleMiddleware = require('../middleware/roleMiddleware');

router.get('/', movieController.getMovies);
router.get('/search/:title', movieController.searchMovieFromAPI);

router.post(
    '/',
    authMiddleware,
    roleMiddleware('admin'),
    movieController.addMovie
);

router.delete(
    '/:id',
    authMiddleware,
    roleMiddleware('admin'),
    movieController.deleteMovie
);

module.exports = router;