import 'package:flutter/material.dart';
import '../models/carro.dart';
import '../services/carro_service.dart';
import '../widgets/carro_card.dart';
import 'carro_form_screen.dart';

class CarroListScreen extends StatefulWidget {
  const CarroListScreen({super.key});

  @override
  State<CarroListScreen> createState() => _CarroListScreenState();
}

class _CarroListScreenState extends State<CarroListScreen> {
  final CarroService _service = CarroService();
  List<Carro> _carros = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _carregarCarros();
  }

  Future<void> _carregarCarros() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final carros = await _service.listar();
      if (!mounted) return;
      setState(() {
        _carros = carros;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _navegarFormulario([Carro? carro]) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => CarroFormScreen(carro: carro),
      ),
    );
    if (result == true) {
      _carregarCarros();
    }
  }

  Future<void> _confirmarDelecao(Carro carro) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar exclusão'),
        content: Text('Deseja realmente excluir o carro ${carro.marca} ${carro.modelo}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmou == true) {
      try {
        await _service.deletar(carro.id!);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${carro.marca} ${carro.modelo} removido com sucesso'),
            backgroundColor: Colors.green,
          ),
        );
        _carregarCarros();
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao remover: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carros'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 48, color: Colors.red),
                      const SizedBox(height: 12),
                      Text(_error!, style: const TextStyle(color: Colors.red)),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _carregarCarros,
                        child: const Text('Tentar novamente'),
                      ),
                    ],
                  ),
                )
              : _carros.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.directions_car, size: 64, color: Colors.grey),
                          SizedBox(height: 16),
                          Text(
                            'Nenhum carro cadastrado',
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Toque no + para adicionar',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: _carregarCarros,
                      child: ListView.builder(
                        itemCount: _carros.length,
                        itemBuilder: (context, index) {
                          final carro = _carros[index];
                          return CarroCard(
                            carro: carro,
                            onEdit: () => _navegarFormulario(carro),
                            onDelete: () => _confirmarDelecao(carro),
                          );
                        },
                      ),
                    ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navegarFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}