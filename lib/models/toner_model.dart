class TonerModel {
  final int preto;
  final int? ciano;
  final int? magenta;
  final int? amarelo;

  TonerModel({required this.preto, this.ciano, this.magenta, this.amarelo});

  factory TonerModel.fromJson(Map<String, dynamic> json) {
    return TonerModel(
      preto: json['preto'],
      ciano: json['ciano'],
      magenta: json['magenta'],
      amarelo: json['amarelo'],
    );
  }
}
