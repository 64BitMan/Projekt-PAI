const API_URL = 'http://127.0.0.1:5000/api/movies';

async function loadMovies() {
    const response = await fetch(API_URL);
    const movies = await response.json();

    displayMovies(movies);
}

function displayMovies(movies) {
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


async function searchMovies() {
    const phrase = document
        .getElementById('searchInput')
        .value
        .toLowerCase()
        .trim();

    const response = await fetch(API_URL);
    const movies = await response.json();

    const filtered = movies.filter(movie =>
        movie.title.toLowerCase().includes(phrase)
    );

    displayMovies(filtered);
}


document.getElementById('searchBtn').addEventListener('click', searchMovies);


document.getElementById('searchInput').addEventListener('keydown', (e) => {
    if (e.key === 'Enter') {
        searchMovies();
    }
});

loadMovies();