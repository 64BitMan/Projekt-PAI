const API_URL = 'http://localhost:5000/api/movies';

async function loadMovies() {
    const response = await fetch(API_URL);
    const movies = await response.json();

    const container = document.getElementById('movies');

    container.innerHTML = '';

    movies.forEach(movie => {
        const card = document.createElement('div');
        card.classList.add('card');

        card.innerHTML = `
            <img src="${movie.poster_url}" alt="poster">

            <div class="card-content">
                <h3>${movie.title}</h3>
                <p><strong>Genre:</strong> ${movie.genre}</p>
                <p><strong>Year:</strong> ${movie.release_year}</p>
                <p>${movie.description}</p>
            </div>
        `;

        container.appendChild(card);
    });
}

loadMovies();