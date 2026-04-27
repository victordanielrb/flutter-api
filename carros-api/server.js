const express = require('express');
const cors = require('cors');
const { initDb } = require('./src/database/db');
const carrosRoutes = require('./src/routes/carrosRoutes');

const PORT = 3005;

async function start() {
  await initDb();

  const app = express();

  app.use(cors());
  app.use(express.json());
  app.use('/api/carros', carrosRoutes);

  app.listen(PORT, () => {
    console.log(`Servidor rodando na porta ${PORT}`);
  });
}

start();