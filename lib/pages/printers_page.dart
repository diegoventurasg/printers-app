import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/printers_controller.dart';
import '../widgets/app_header.dart';
import '../widgets/printer_card.dart';

class PrintersPage extends StatefulWidget {
  const PrintersPage({super.key});

  @override
  State<PrintersPage> createState() => _PrintersPageState();
}

class _PrintersPageState extends State<PrintersPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PrintersController>().fetchPrinters();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      body: Column(
        children: [
          const AppHeader(title: 'Impressoras'),

          Expanded(
            child: Consumer<PrintersController>(
              builder: (context, controller, _) {
                // LOADING
                if (controller.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                // ERRO
                if (controller.error != null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Erro ao carregar impressoras',
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Text(controller.error!, textAlign: TextAlign.center),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: controller.fetchPrinters,
                            child: const Text('Tentar novamente'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                // LISTA VAZIA
                if (controller.printers.isEmpty) {
                  return const Center(
                    child: Text('Nenhuma impressora encontrada'),
                  );
                }

                // LISTA
                return RefreshIndicator(
                  onRefresh: controller.fetchPrinters,
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 16),
                    itemCount: controller.printers.length,
                    itemBuilder: (context, index) {
                      return PrinterCard(printer: controller.printers[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
