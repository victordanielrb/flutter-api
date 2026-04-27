class Carro {
  final int? id;
  final String marca;
  final String modelo;
  final int ano;
  final String placa;
  final String cor;

  Carro({
    this.id,
    required this.marca,
    required this.modelo,
    required this.ano,
    required this.placa,
    required this.cor,
  });

  factory Carro.fromJson(Map<String, dynamic> json) {
    return Carro(
      id: json['id'],
      marca: json['marca'],
      modelo: json['modelo'],
      ano: json['ano'],
      placa: json['placa'],
      cor: json['cor'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'marca': marca,
      'modelo': modelo,
      'ano': ano,
      'placa': placa,
      'cor': cor,
    };
  }
}