import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    switch (status) {
      case 'Actif':
        bg = Colors.green.shade100;
        break;
      case 'Suspendu':
        bg = Colors.red.shade100;
        break;
      case 'Nouveau':
        bg = Colors.blue.shade100;
        break;
      case 'En cours':
        bg = Colors.orange.shade100;
        break;
      case 'Résolu':
        bg = Colors.green.shade100;
        break;
      default:
        bg = Colors.grey.shade200;
    }
    return Chip(
      label: Text(status),
      backgroundColor: bg,
    );
  }
}
