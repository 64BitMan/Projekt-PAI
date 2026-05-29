process.env.NODE_ENV = 'test';

const request = require('supertest');
const app = require('../server/server');

describe('Movies API', () => {

    test('GET /api/movies should return 200', async () => {
        const res = await request(app).get('/api/movies');
        expect(res.statusCode).toBe(200);
    });

});