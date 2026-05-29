process.env.NODE_ENV = 'test';

const request = require('supertest');
const app = require('../server/server');

describe('MovieLibrary API', () => {

    test('GET /api/movies should return movies list', async () => {
        const res = await request(app).get('/api/movies');
        expect(res.statusCode).toBe(200);
        expect(Array.isArray(res.body)).toBe(true);
    });

    test('POST /api/auth/register should create user', async () => {
        const res = await request(app)
            .post('/api/auth/register')
            .send({
                username: 'testuser',
                email: 'test@test.com',
                password: '123456'
            });

        expect(res.statusCode).toBe(200);
    });

    test('POST /api/auth/login should login user', async () => {
        const res = await request(app)
            .post('/api/auth/login')
            .send({
                email: 'test@test.com',
                password: '123456'
            });

        expect(res.statusCode).toBe(200);
    });

    test('POST /api/movies without auth should return 401', async () => {
        const res = await request(app)
            .post('/api/movies')
            .send({
                title: 'Test Movie'
            });

        expect(res.statusCode).toBe(401);
    });

    test('DELETE /api/movies should require auth', async () => {
        const res = await request(app)
            .delete('/api/movies/1');

        expect(res.statusCode).toBe(401);
    });
});