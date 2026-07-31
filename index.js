const express = require('express');
const cors = require('cors');
const db = require('./db');

const app = express();
const PORT = 3000;

// Middlewares
app.use(cors());
app.use(express.json());

// Ruta principal de prueba
app.get('/', (req, res) => {
    res.send('API de Laboratorio Clínico Funcionando 🚀');
});

// Ruta para obtener todos los exámenes (Fase 3)
app.get('/api/examenes', async (req, res) => {
    try {
        const [rows] = await db.query('SELECT * FROM examenes');
        res.json(rows);
    } catch (error) {
        res.status(500).json({ error: 'Error al obtener los exámenes', detalle: error.message });
    }
});

// Iniciar servidor
app.listen(PORT, () => {
    console.log(`🔥 Servidor corriendo en http://localhost:${PORT}`);
});