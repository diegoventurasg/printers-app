import 'package:flutter/material.dart';
import '../models/printer_detail_model.dart';
import 'toner_level_bar.dart';

class PrinterCard extends StatelessWidget {
  final PrinterDetailModel printer;

  const PrinterCard({super.key, required this.printer});

  @override
  Widget build(BuildContext context) {
    final bool isOnline = printer.status == 'online';
    final bool isOffline = printer.status == 'offline';
    final bool isLoading = printer.status == 'carregando';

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
          // =========================
          // TOPO: ÍCONE + NOME + STATUS
          // =========================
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

              _StatusBadge(status: printer.status),
            ],
          ),

          const SizedBox(height: 6),

          // Modelo e IP
          Text(
            '${printer.modelo} • ${printer.ip}',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),

          if (printer.message.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              printer.message,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
            ),
          ],

          const SizedBox(height: 14),

          // =========================
          // ESTADOS
          // =========================

          // LOADING
          if (isLoading)
            const Row(
              children: [
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                SizedBox(width: 8),
                Text('Consultando status...'),
              ],
            ),

          // OFFLINE
          if (isOffline)
            const Text(
              'Impressora offline',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),

          // ONLINE + TONERS
          if (isOnline && printer.toners != null) ...[
            // MONO
            if (!printer.color)
              TonerLevelBar(
                percent: printer.toners?.preto,
                color: Colors.black,
              ),

            // COLORIDA
            if (printer.color) ...[
              TonerLevelBar(
                percent: printer.toners!.preto,
                color: Colors.black,
              ),
              const SizedBox(height: 8),
              TonerLevelBar(
                percent: printer.toners?.ciano!,
                color: Colors.cyan,
              ),
              const SizedBox(height: 8),
              TonerLevelBar(
                percent: printer.toners?.magenta!,
                color: Colors.pink,
              ),
              const SizedBox(height: 8),
              TonerLevelBar(
                percent: printer.toners?.amarelo!,
                color: Colors.yellow.shade700,
              ),
            ],
          ],
        ],
      ),
    );
  }
}

// =========================
// BADGE DE STATUS
// =========================
class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;

    switch (status) {
      case 'online':
        color = Colors.green;
        label = 'ONLINE';
        break;
      case 'offline':
        color = Colors.red;
        label = 'OFFLINE';
        break;
      default:
        color = Colors.orange;
        label = '...';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
