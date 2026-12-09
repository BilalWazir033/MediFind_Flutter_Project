import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';

class MedicineSearchScreen extends StatefulWidget {
  const MedicineSearchScreen({super.key});

  @override
  State<MedicineSearchScreen> createState() => _MedicineSearchScreenState();
}

class _MedicineSearchScreenState extends State<MedicineSearchScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  static const _medicines = [
    _Medicine(
      name: 'Paracetamol 500mg',
      category: 'Pain relief · Pack of 20',
      price: 'Rs. 120',
      pharmacy: 'City Care Pharmacy',
      distance: '0.8 km',
      available: true,
    ),
    _Medicine(
      name: 'Vitamin C 1000mg',
      category: 'Supplement · Pack of 30',
      price: 'Rs. 450',
      pharmacy: 'Health Plus Pharmacy',
      distance: '1.2 km',
      available: true,
    ),
    _Medicine(
      name: 'Cetirizine 10mg',
      category: 'Allergy relief · Pack of 10',
      price: 'Rs. 90',
      pharmacy: 'Green Cross Pharmacy',
      distance: '1.6 km',
      available: true,
    ),
    _Medicine(
      name: 'Antiseptic Cream 30g',
      category: 'First aid · Tube',
      price: 'Rs. 220',
      pharmacy: 'City Care Pharmacy',
      distance: '0.8 km',
      available: false,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _medicines
        .where(
          (medicine) =>
              medicine.name.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Find medicines')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search medicine name',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        ),
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 18,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 5),
                  const Expanded(
                    child: Text(
                      'Showing pharmacies near Peshawar',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                  Text(
                    '${items.length} results',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: Text('No sample medicines match your search.'),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) =>
                          _MedicineCard(medicine: items[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Medicine {
  const _Medicine({
    required this.name,
    required this.category,
    required this.price,
    required this.pharmacy,
    required this.distance,
    required this.available,
  });
  final String name, category, price, pharmacy, distance;
  final bool available;
}

class _MedicineCard extends StatelessWidget {
  const _MedicineCard({required this.medicine});
  final _Medicine medicine;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    elevation: 0,
    color: AppColors.white,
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
            children: [
              CircleAvatar(
                backgroundColor: AppColors.background,
                child: const Icon(
                  Icons.medication_outlined,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medicine.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      medicine.category,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Text(
                medicine.price,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              const Icon(
                Icons.storefront_outlined,
                size: 18,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  medicine.pharmacy,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                medicine.distance,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(
                medicine.available ? Icons.check_circle : Icons.info_outline,
                size: 17,
                color: medicine.available
                    ? AppColors.success
                    : AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                medicine.available ? 'In stock' : 'Currently unavailable',
                style: TextStyle(
                  color: medicine.available
                      ? AppColors.success
                      : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Pharmacy contact details are planned for Week 13.',
                    ),
                  ),
                ),
                child: const Text('Details'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
