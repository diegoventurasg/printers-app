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
  List<PrinterDetailModel> printers = [];

  Future<void> fetchPrinters() async {
    try {
      loading = true;
      error = null;
      notifyListeners();

      final listResponse = await http.get(Uri.parse('$baseUrl/printers'));

      if (listResponse.statusCode != 200) {
        throw Exception('Erro ao buscar impressoras');
      }

      final List data = jsonDecode(listResponse.body);

      final list = data.map((e) => PrinterListModel.fromJson(e)).toList();

      final List<PrinterDetailModel> details = [];

      for (final printer in list) {
        final detailResponse = await http.get(
          Uri.parse('$baseUrl/printer/${printer.id}'),
        );

        if (detailResponse.statusCode == 200) {
          details.add(
            PrinterDetailModel.fromJson(jsonDecode(detailResponse.body)),
          );
        }
      }

      printers = details;
    } catch (e) {
      error = e.toString();
    }

    loading = false;
    notifyListeners();
  }
}
