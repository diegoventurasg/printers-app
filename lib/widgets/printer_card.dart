import 'package:flutter/material.dart';
import '../models/printer_detail_model.dart';
import 'toner_level_bar.dart';

class PrinterCard extends StatelessWidget {
  final PrinterDetailModel printer;

  const PrinterCard({super.key, required this.printer});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nome + ícone
          Row(
            children: [
              const Icon(Icons.print, size: 32, color: Colors.grey),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  printer.nome,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // MONO
          if (!printer.color) ...[
            TonerLevelBar(
              percent: printer.toners.preto.toDouble(),
              color: Colors.black,
            ),
          ],

          // COLORIDA
          if (printer.color) ...[
            TonerLevelBar(
              percent: printer.toners.preto.toDouble(),
              color: Colors.black,
            ),
            const SizedBox(height: 8),
            TonerLevelBar(
              percent: printer.toners.ciano!.toDouble(),
              color: Colors.cyan,
            ),
            const SizedBox(height: 8),
            TonerLevelBar(
              percent: printer.toners.magenta!.toDouble(),
              color: Colors.pink,
            ),
            const SizedBox(height: 8),
            TonerLevelBar(
              percent: printer.toners.amarelo!.toDouble(),
              color: Colors.yellow.shade700,
            ),
          ],
        ],
      ),
    );
  }
}
