import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../services/visit_service.dart';
import '../../models/visit.dart';
import '../../config/theme.dart';

class CollaborateurHomeScreen extends StatefulWidget {
  const CollaborateurHomeScreen({super.key});

  @override
  State<CollaborateurHomeScreen> createState() => _CollaborateurHomeScreenState();
}

class _CollaborateurHomeScreenState extends State<CollaborateurHomeScreen> {
  final VisitService _service = VisitService();
  List<Visit> _visits = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final visits = await _service.list();
      setState(() => _visits = visits);
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Vize-It'),
            if (user != null)
              Text(
                user.fullName,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: VizeTheme.textSecondary),
              ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().logout();
              if (!mounted) return;
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _visits.isEmpty
              ? const Center(child: Text('Aucune visite', style: TextStyle(color: VizeTheme.textSecondary)))
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _visits.length,
                    itemBuilder: (context, index) {
                      final visit = _visits[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: VizeTheme.primary,
                            child: Text(
                              visit.visitorName.substring(0, 1).toUpperCase(),
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                          title: Text(visit.visitorName, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(
                            '${visit.scheduledStart.day}/${visit.scheduledStart.month} '
                            '${visit.scheduledStart.hour.toString().padLeft(2, '0')}:${visit.scheduledStart.minute.toString().padLeft(2, '0')}',
                          ),
                          trailing: _statusBadge(visit.status),
                        ),
                      );
                    },
                  ),
                ),
    );
  }

  Widget _statusBadge(String status) {
    final colors = {
      'programmed': Colors.blue,
      'checked_in': Colors.green,
      'checked_out': Colors.grey,
      'cancelled': Colors.red,
    };
    final labels = {
      'programmed': 'Programmée',
      'checked_in': 'Entrée',
      'checked_out': 'Sortie',
      'cancelled': 'Annulée',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: (colors[status] ?? Colors.grey).withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        labels[status] ?? status,
        style: TextStyle(color: colors[status], fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}
