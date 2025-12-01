import 'toner_model.dart';

class PrinterDetailModel {
  final int id;
  final String local;
  final String nome;
  final String ip;
  final String modelo;
  final bool color;
  final String status;
  final String message;
  final TonerModel? toners;

  PrinterDetailModel({
    required this.id,
    required this.local,
    required this.nome,
    required this.ip,
    required this.modelo,
    required this.color,
    required this.status,
    required this.message,
    required this.toners,
  });

  factory PrinterDetailModel.fromJson(Map<String, dynamic> json) {
    return PrinterDetailModel(
      id: json['id'],
      local: json['local'],
      nome: json['nome'],
      ip: json['ip'],
      modelo: json['modelo'],
      color: json['color'],
      status: json['status'],
      message: json['message'],
      toners: json['toners'] != null
          ? TonerModel.fromJson(json['toners'])
          : null,
    );
  }
}
