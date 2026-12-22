import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/api_service.dart';
import '../chat/chat_screen.dart';

class MedicineSearchScreen extends StatefulWidget {
  const MedicineSearchScreen({super.key});

  @override
  State<MedicineSearchScreen> createState() => _MedicineSearchScreenState();
}

class _MedicineSearchScreenState extends State<MedicineSearchScreen> {
  final _medicine = TextEditingController();
  final _longitude = TextEditingController(text: '71.5249');
  final _latitude = TextEditingController(text: '34.0151');
  List<Map<String, dynamic>> _pharmacies = [];
  bool _busy = false;
  bool _searched = false;

  @override
  void dispose() {
    _medicine.dispose();
    _longitude.dispose();
    _latitude.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final query = _medicine.text.trim();
    final longitude = double.tryParse(_longitude.text.trim());
    final latitude = double.tryParse(_latitude.text.trim());
    if (query.isEmpty) {
      _message('Enter a medicine name to request availability.');
      return;
    }
    if (longitude == null ||
        latitude == null ||
        !longitude.isFinite ||
        !latitude.isFinite ||
        longitude < -180 ||
        longitude > 180 ||
        latitude < -90 ||
        latitude > 90) {
      _message('Enter valid longitude and latitude coordinates.');
      return;
    }

    setState(() {
      _busy = true;
      _searched = false;
    });
    try {
      final results = await ApiService.instance.createMedicineRequest(
        medicine: query,
        longitude: longitude,
        latitude: latitude,
      );
      if (!mounted) return;
      setState(() {
        _pharmacies = results;
        _searched = true;
      });
      _message(
        results.isEmpty
            ? 'Request submitted. No approved online pharmacies were found nearby.'
            : 'Request submitted. ${results.length} nearby pharmacy result(s).',
      );
    } on ApiException catch (error) {
      if (mounted) _message(error.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _message(String value) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(value)));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Find medicines')),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Medicine availability',
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 7),
                Text(
                  'Search near you',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Send a request to nearby approved pharmacies.',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _medicine,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Medicine or tablet name',
              hintText: 'e.g. Paracetamol 500mg',
              prefixIcon: Icon(Icons.medication_outlined),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Search coordinates',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          const Text(
            'Format: longitude, latitude. Peshawar is prefilled; change it for your area.',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _longitude,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Longitude',
                    prefixIcon: Icon(Icons.explore_outlined),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _latitude,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Latitude',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: _busy ? null : _search,
            icon: _busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.search),
            label: Text(_busy ? 'Searching…' : 'Request availability'),
          ),
          const SizedBox(height: 24),
          if (_searched) ...[
            Text(
              'Nearby pharmacies (${_pharmacies.length})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            if (_pharmacies.isEmpty)
              const _EmptyResults()
            else
              ..._pharmacies.map(
                (pharmacy) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _PharmacyCard(
                    pharmacy: pharmacy,
                    medicine: _medicine.text.trim(),
                  ),
                ),
              ),
          ],
          const SizedBox(height: 14),
          const Text(
            'Popular searches',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final name in [
                'Paracetamol',
                'Ibuprofen',
                'Amoxicillin',
                'Cetirizine',
                'Aspirin',
                'Metformin',
              ])
                ActionChip(
                  label: Text(name),
                  onPressed: () => setState(() => _medicine.text = name),
                ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Availability is provided by participating pharmacies. Confirm the medicine, strength, and price directly before visiting.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    ),
  );
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults();

  @override
  Widget build(BuildContext context) => Card(
    color: AppColors.white,
    child: const Padding(
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          Icon(
            Icons.store_mall_directory_outlined,
            color: AppColors.textSecondary,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'No approved online pharmacies were found within 10 km. Your request was still recorded.',
            ),
          ),
        ],
      ),
    ),
  );
}

class _PharmacyCard extends StatelessWidget {
  const _PharmacyCard({required this.pharmacy, required this.medicine});
  final Map<String, dynamic> pharmacy;
  final String medicine;

  @override
  Widget build(BuildContext context) {
    final name = pharmacy['name']?.toString() ?? 'Pharmacy';
    final coordinates = pharmacy['location'] is Map
        ? (pharmacy['location'] as Map)['coordinates']
        : null;
    final coordinateText = coordinates is List && coordinates.length >= 2
        ? 'Coordinates: ${coordinates[1]}, ${coordinates[0]}'
        : 'Nearby pharmacy';
    return Card(
      color: AppColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  backgroundColor: AppColors.background,
                  child: Icon(Icons.local_pharmacy_outlined, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text('${pharmacy['phone'] ?? 'Contact pharmacy for details'}\n$coordinateText'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Chip(label: Text('Online')),
                TextButton.icon(
                  onPressed: () {
                    final id = ApiService.instance.startDemoConversation(
                      pharmacyName: name,
                      medicine: medicine,
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => ChatScreen(conversationId: id),
                      ),
                    );
                  },
                  icon: const Icon(Icons.chat_bubble_outline, size: 16),
                  label: const Text('Chat'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

