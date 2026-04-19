const express = require('express');
const app = express();
app.get('/grades', (req, res) => res.json({ service: 'Grades Service', status: 'running' }));
app.listen(3003, () => console.log('Grades Service running on port 3003'));