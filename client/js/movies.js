const MOVIE_API = 'http://127.0.0.1:5000/api/movies';

const movieForm = document.getElementById('movieForm');

if (movieForm) {
    movieForm.addEventListener('submit', async (e) => {
        e.preventDefault();

        const movie = {
            title: document.getElementById('title').value,
            genre: document.getElementById('genre').value,
            release_year: document.getElementById('release_year').value,
            poster_url: document.getElementById('poster_url').value,
            description: document.getElementById('description').value
        };

        const response = await fetch(MOVIE_API, {
            method: 'POST',
            credentials: 'include', 
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(movie)
        });

        const data = await response.json();

        alert(data.message);
    });
}