const express = require('express');
const app = express();
app.get('/auth', (req, res) => res.json({ service: 'Auth Service', status: 'running' }));
app.listen(3001, () => console.log('Auth Service running on port 3001'));