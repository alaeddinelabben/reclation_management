import '../../domain/entities.dart';

abstract class AppRepository {
  List<Client> getClients();
  List<Reclamation> getReclamations();
  List<Reclamation> getReclamationsForClient(String clientId);
  void addReclamation(Reclamation reclamation);
  void updateReclamationStatus(String id, String status);
  int countReclamationsByStatus(String status);
}
