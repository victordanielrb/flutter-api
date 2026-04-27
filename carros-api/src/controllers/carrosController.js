const { getDb, saveDb } = require('../database/db');

function listar(req, res) {
  const db = getDb();
  const stmt = db.prepare('SELECT * FROM carros');
  const carros = [];
  while (stmt.step()) {
    carros.push(stmt.getAsObject());
  }
  stmt.free();
  res.json(carros);
}

function buscarPorId(req, res) {
  const db = getDb();
  const { id } = req.params;
  const stmt = db.prepare('SELECT * FROM carros WHERE id = ?');
  stmt.bind([Number(id)]);
  let carro = null;
  if (stmt.step()) {
    carro = stmt.getAsObject();
  }
  stmt.free();

  if (!carro) {
    return res.status(404).json({ erro: 'Carro não encontrado' });
  }

  res.json(carro);
}

function criar(req, res) {
  const db = getDb();
  const { marca, modelo, ano, placa, cor } = req.body;

  if (!marca || !modelo || !ano || !placa || !cor) {
    return res.status(400).json({ erro: 'Todos os campos são obrigatórios: marca, modelo, ano, placa, cor' });
  }

  try {
    db.run('INSERT INTO carros (marca, modelo, ano, placa, cor) VALUES (?, ?, ?, ?, ?)', [marca, modelo, Number(ano), placa, cor]);
    const id = db.exec('SELECT last_insert_rowid()')[0].values[0][0];
    saveDb();

    const stmt = db.prepare('SELECT * FROM carros WHERE id = ?');
    stmt.bind([id]);
    let carro = null;
    if (stmt.step()) {
      carro = stmt.getAsObject();
    }
    stmt.free();

    res.status(201).json(carro);
  } catch (err) {
    if (err.message && err.message.includes('UNIQUE')) {
      return res.status(400).json({ erro: 'Placa já cadastrada' });
    }
    res.status(500).json({ erro: 'Erro ao criar carro', detalhe: err.message });
  }
}

function atualizar(req, res) {
  const db = getDb();
  const { id } = req.params;
  const { marca, modelo, ano, placa, cor } = req.body;

  const checkStmt = db.prepare('SELECT * FROM carros WHERE id = ?');
  checkStmt.bind([Number(id)]);
  const exists = checkStmt.step();
  checkStmt.free();

  if (!exists) {
    return res.status(404).json({ erro: 'Carro não encontrado' });
  }

  try {
    db.run('UPDATE carros SET marca = ?, modelo = ?, ano = ?, placa = ?, cor = ? WHERE id = ?', [marca, modelo, Number(ano), placa, cor, Number(id)]);
    saveDb();

    const stmt = db.prepare('SELECT * FROM carros WHERE id = ?');
    stmt.bind([Number(id)]);
    let carro = null;
    if (stmt.step()) {
      carro = stmt.getAsObject();
    }
    stmt.free();

    res.json(carro);
  } catch (err) {
    if (err.message && err.message.includes('UNIQUE')) {
      return res.status(400).json({ erro: 'Placa já cadastrada' });
    }
    res.status(500).json({ erro: 'Erro ao atualizar carro' });
  }
}

function deletar(req, res) {
  const db = getDb();
  const { id } = req.params;

  const checkStmt = db.prepare('SELECT * FROM carros WHERE id = ?');
  checkStmt.bind([Number(id)]);
  const exists = checkStmt.step();
  checkStmt.free();

  if (!exists) {
    return res.status(404).json({ erro: 'Carro não encontrado' });
  }

  db.run('DELETE FROM carros WHERE id = ?', [Number(id)]);
  saveDb();

  res.json({ mensagem: 'Carro removido com sucesso' });
}

module.exports = { listar, buscarPorId, criar, atualizar, deletar };