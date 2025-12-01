import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/printer_list_model.dart';
import '../models/printer_detail_model.dart';

class PrintersController extends ChangeNotifier {
  final String baseUrl = dotenv.env['API_BASE_URL']!;

  bool loading = true;
  String? error;

  // Lista final usada na UI
  List<PrinterDetailModel> printers = [];

  Future<void> fetchPrinters() async {
    try {
      loading = true;
      error = null;
      notifyListeners();

      final response = await http.get(Uri.parse('$baseUrl/printers'));

      if (response.statusCode != 200) {
        throw Exception('Erro ao buscar lista de impressoras');
      }

      final List data = jsonDecode(response.body);

      // Converte a lista básica em "detalhe parcial"
      printers = data.map((e) {
        final basic = PrinterListModel.fromJson(e);

        return PrinterDetailModel(
          id: basic.id,
          local: basic.local,
          nome: basic.nome,
          ip: basic.ip,
          modelo: basic.modelo,
          color: basic.color,
          status: 'carregando', // enquanto busca detalhes
          message: '',
          toners: null, // ainda não veio
        );
      }).toList();

      loading = false;
      notifyListeners();

      _fetchDetailsInParallel();
    } catch (e) {
      error = e.toString();
      loading = false;
      notifyListeners();
    }
  }

  void _fetchDetailsInParallel() {
    for (int i = 0; i < printers.length; i++) {
      _fetchSinglePrinterDetail(i, printers[i].id);
    }
  }

  Future<void> _fetchSinglePrinterDetail(int index, int id) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/printer/$id'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final updated = PrinterDetailModel.fromJson(data);

        // Substitui apenas esse item
        printers[index] = updated;
      } else {
        // API respondeu erro → força offline
        _setOffline(index);
      }
    } catch (e) {
      // Timeout ou erro de rede → offline
      _setOffline(index);
      print(Uri.parse('$baseUrl/printer/$id'));
      print(e);
    }

    notifyListeners();
  }

  void _setOffline(int index) {
    printers[index] = PrinterDetailModel(
      id: printers[index].id,
      local: printers[index].local,
      nome: printers[index].nome,
      ip: printers[index].ip,
      modelo: printers[index].modelo,
      color: printers[index].color,
      status: 'offline',
      message: 'Falha ao obter dados da impressora',
      toners: printers[index].toners,
    );
  }
}
