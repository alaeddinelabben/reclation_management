import 'dart:io';

import 'package:flutter/material.dart';
import 'package:reclation_management/core/theme/app_theme.dart';
import 'package:reclation_management/domain/entities.dart';
import 'package:reclation_management/domain/repositories/repository.dart';
import 'package:reclation_management/presentation/screens/add_reclamation_screen.dart';

class ClientDetailScreen extends StatefulWidget {
  final Client client;
  final AppRepository repository;

  const ClientDetailScreen({super.key, required this.client, required this.repository});

  @override
  State<ClientDetailScreen> createState() => _ClientDetailScreenState();
}

class _ClientDetailScreenState extends State<ClientDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final client = widget.client;
    final reclamations = widget.repository.getReclamationsForClient(client.id);
    return Scaffold(
      appBar: AppBar(title: Text(client.name)),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow('Téléphone', client.phone),
                  _infoRow('CIN', client.cin),
                  _infoRow('Offre', client.offer),
                  _infoRow('Ville', client.city),
                  _infoRow("Date d'inscription", client.joinDate),
                  _infoRow('Statut', client.status),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Réclamations (${reclamations.length})',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ElevatedButton.icon(
                  onPressed: () async {
                    final added = await Navigator.push<bool>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddReclamationScreen(
                          client: client,
                          repository: widget.repository,
                        ),
                      ),
                    );
                    if (added == true) {
                      setState(() {});
                    }
                  },
                  icon: const Icon(Icons.add, color: Colors.black87),
                  label: const Text('Ajouter', style: TextStyle(color: Colors.black87)),
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.orangeBrand),
                ),
              ],
            ),
          ),
          Expanded(
            child: reclamations.isEmpty
                ? const Center(child: Text('Aucune réclamation'))
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: reclamations.length,
                    separatorBuilder: (context, _) => const Divider(),
                    itemBuilder: (context, i) {
                      final r = reclamations[i];
                      return ListTile(
                        leading: r.imagePath != null
                            ? CircleAvatar(
                                backgroundImage: FileImage(File(r.imagePath!)),
                                radius: 24,
                              )
                            : const CircleAvatar(child: Icon(Icons.receipt_long)),
                        title: Text(r.subject),
                        subtitle: Text('${r.date} • ${r.priority}'),
                        trailing: DropdownButton<String>(
                          value: r.status,
                          items: const [
                            DropdownMenuItem(value: 'Nouveau', child: Text('Nouveau')),
                            DropdownMenuItem(value: 'En cours', child: Text('En cours')),
                            DropdownMenuItem(value: 'Résolu', child: Text('Résolu')),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              widget.repository.updateReclamationStatus(r.id, v);
                              setState(() {});
                            }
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

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label, style: const TextStyle(color: Colors.black54))),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87))),
        ],
      ),
    );
  }
}
