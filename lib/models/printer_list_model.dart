class PrinterListModel {
  final int id;
  final String local;
  final String nome;
  final String ip;
  final String modelo;
  final bool color;

  PrinterListModel({
    required this.id,
    required this.local,
    required this.nome,
    required this.ip,
    required this.modelo,
    required this.color,
  });

  factory PrinterListModel.fromJson(Map<String, dynamic> json) {
    return PrinterListModel(
      id: json['id'],
      local: json['local'],
      nome: json['nome'],
      ip: json['ip'],
      modelo: json['modelo'],
      color: json['color'],
    );
  }
}
