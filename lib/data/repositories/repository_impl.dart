import '../../../domain/entities.dart';
import '../../../domain/repositories/repository.dart';

class AppRepositoryImpl implements AppRepository {
  final List<Client> _clients = [
    const Client(
      id: 'C001',
      name: 'Mohamed Ben Salah',
      phone: '20123456',
      cin: '12345678',
      offer: 'Orange Pass 30Go',
      status: 'Actif',
      joinDate: '2023-02-15',
      city: 'Tunis',
    ),
    const Client(
      id: 'C002',
      name: 'Amal Trabelsi',
      phone: '20987654',
      cin: '87654321',
      offer: 'Orange Illimité 100Go',
      status: 'Actif',
      joinDate: '2022-11-03',
      city: 'Sfax',
    ),
    const Client(
      id: 'C003',
      name: 'Yassine Gharbi',
      phone: '20551234',
      cin: '11223344',
      offer: 'Orange Pass 10Go',
      status: 'Suspendu',
      joinDate: '2024-01-20',
      city: 'Sousse',
    ),
    const Client(
      id: 'C004',
      name: 'Fatma Bouzid',
      phone: '20778899',
      cin: '55667788',
      offer: 'Orange Famille',
      status: 'Actif',
      joinDate: '2023-07-09',
      city: 'Nabeul',
    ),
    const Client(
      id: 'C005',
      name: 'Karim Mejri',
      phone: '20334455',
      cin: '99887766',
      offer: 'Orange Pass 50Go',
      status: 'Actif',
      joinDate: '2021-09-12',
      city: 'Monastir',
    ),
  ];

  final List<Reclamation> _reclamations = [
    Reclamation(
      id: 'R001',
      clientId: 'C001',
      subject: 'Problème de connexion internet',
      description: 'Le débit est très lent depuis 3 jours.',
      status: 'En cours',
      priority: 'Haute',
      date: '2026-08-01',
      imagePath: null,
    ),
    Reclamation(
      id: 'R002',
      clientId: 'C001',
      subject: 'Facture erronée',
      description: 'Montant facturé supérieur à l’offre souscrite.',
      status: 'Nouveau',
      priority: 'Moyenne',
      date: '2026-08-05',
      imagePath: null,
    ),
    Reclamation(
      id: 'R003',
      clientId: 'C002',
      subject: 'Portabilité du numéro',
      description: 'Demande de transfert vers un autre opérateur bloquée.',
      status: 'Résolu',
      priority: 'Basse',
      date: '2026-07-28',
      imagePath: null,
    ),
    Reclamation(
      id: 'R004',
      clientId: 'C003',
      subject: 'Suspension injustifiée',
      description: 'Ligne suspendue sans notification préalable.',
      status: 'Nouveau',
      priority: 'Haute',
      date: '2026-08-08',
      imagePath: null,
    ),
    Reclamation(
      id: 'R005',
      clientId: 'C004',
      subject: 'Renouvellement d’offre',
      description: 'Demande de passage à Orange Famille Plus.',
      status: 'En cours',
      priority: 'Moyenne',
      date: '2026-08-03',
      imagePath: null,
    ),
  ];

  @override
  List<Client> getClients() => List.unmodifiable(_clients);

  @override
  List<Reclamation> getReclamations() => List.unmodifiable(_reclamations);

  @override
  List<Reclamation> getReclamationsForClient(String clientId) {
    return _reclamations.where((r) => r.clientId == clientId).toList();
  }

  @override
  void addReclamation(Reclamation reclamation) {
    _reclamations.insert(0, reclamation);
  }

  @override
  void updateReclamationStatus(String id, String status) {
    final index = _reclamations.indexWhere((r) => r.id == id);
    if (index != -1) {
      _reclamations[index] = _reclamations[index].copyWith(status: status);
    }
  }

  @override
  int countReclamationsByStatus(String status) {
    return _reclamations.where((r) => r.status == status).length;
  }
}
