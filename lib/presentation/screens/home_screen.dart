import 'package:flutter/material.dart';
import 'package:reclation_management/core/theme/app_theme.dart';
import 'package:reclation_management/domain/entities.dart';
import 'package:reclation_management/domain/repositories/repository.dart';
import 'package:reclation_management/presentation/screens/client_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppRepository repository;

  const HomeScreen({super.key, required this.repository});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Client> get _filteredClients {
    final clients = widget.repository.getClients();
    if (_query.isEmpty) return clients;
    return clients
        .where((c) =>
            c.name.toLowerCase().contains(_query.toLowerCase()) ||
            c.phone.contains(_query) ||
            c.city.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.repository.getReclamations().length;
    final nouveau = widget.repository.countReclamationsByStatus('Nouveau');
    final encours = widget.repository.countReclamationsByStatus('En cours');
    final resolu = widget.repository.countReclamationsByStatus('Résolu');

    return Scaffold(
      appBar: AppBar(title: const Text('Orange Tunisie - CRM')),
      body: Column(
        children: [
          _buildStats(total, nouveau, encours, resolu),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _search,
              decoration: const InputDecoration(
                labelText: 'Rechercher un client',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _filteredClients.length,
              separatorBuilder: (context, _) => const Divider(),
              itemBuilder: (context, i) {
                final client = _filteredClients[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.orangeBrand,
                    child: Text(
                      client.name.substring(0, 1),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(client.name),
                  subtitle: Text('${client.phone} • ${client.offer}'),
                  trailing: Chip(
                    label: Text(client.status),
                    backgroundColor: client.status == 'Actif'
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    labelStyle: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
                  ),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ClientDetailScreen(
                          client: client,
                          repository: widget.repository,
                        ),
                      ),
                    );
                    setState(() {});
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats(int total, int nouveau, int encours, int resolu) {
    return Container(
      color: AppTheme.orangeBrand.withValues(alpha: 0.08),
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _stat('Clients', widget.repository.getClients().length.toString(), Colors.black),
          _stat('Nouveau', nouveau.toString(), Colors.blue),
          _stat('En cours', encours.toString(), Colors.orange),
          _stat('Résolu', resolu.toString(), Colors.green),
          _stat('Total', total.toString(), Colors.grey),
        ],
      ),
    );
  }

  Widget _stat(String label, String value, Color color) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black87)),
      ],
    );
  }
}
