import 'package:flutter/material.dart';
import '../models/carro.dart';

class CarroCard extends StatelessWidget {
  final Carro carro;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CarroCard({
    super.key,
    required this.carro,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: _corToColor(carro.cor),
              child: Text(
                carro.marca.substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${carro.marca} ${carro.modelo}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 12,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text('${carro.ano}', style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.directions_car, size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(carro.placa, style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, size: 14, color: _corToColor(carro.cor)),
                          const SizedBox(width: 4),
                          Text(carro.cor, style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: onEdit,
              tooltip: 'Editar',
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: onDelete,
              tooltip: 'Deletar',
            ),
          ],
        ),
      ),
    );
  }

  Color _corToColor(String cor) {
    const cores = {
      'Preto': Colors.black,
      'Branco': Colors.grey,
      'Prata': Colors.blueGrey,
      'Vermelho': Colors.red,
      'Azul': Colors.blue,
      'Verde': Colors.green,
      'Amarelo': Colors.amber,
      'Cinza': Colors.grey,
      'Marrom': Colors.brown,
      'Rosa': Colors.pink,
      'Roxo': Colors.purple,
      'Laranja': Colors.orange,
    };
    return cores[cor] ?? Colors.indigo;
  }
}