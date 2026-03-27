const express = require('express');
const app = express();
const PORT = 8080;

if (!process.env.APP_SECRET) {
    console.error('Error: APP_SECRET is not set');
    process.exit(1);
}

app.get('/health', (req, res) => {
    res.send('OK');
});

app.listen(PORT, () => {
    console.log(`App listening on port ${PORT}`);
});