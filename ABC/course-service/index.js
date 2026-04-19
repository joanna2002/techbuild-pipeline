const express = require('express');
const app = express();
app.get('/courses', (req, res) => res.json({ service: 'Course Service', status: 'running' }));
app.listen(3002, () => console.log('Course Service running on port 3002'));