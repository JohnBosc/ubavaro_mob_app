import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class MyParcelsPage extends StatefulWidget {
  const MyParcelsPage({super.key});

  @override
  State<MyParcelsPage> createState() => _MyParcelsPageState();
}

enum _ParcelCategory { onlineOrder, parcel }

enum _ParcelState { onHold, inProgress, delivered }

class _Parcel {
  const _Parcel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.state,
    required this.date,
    this.price = '',
  });

  final String id;
  final String title;
  final String description;
  final _ParcelCategory category;
  final _ParcelState state;
  final String date;
  final String price;
}

class _MyParcelsPageState extends State<MyParcelsPage> {
  int _selectedCategory = 0; // 0 = All, 1 = Online Order, 2 = Parcels
  int _selectedState =
      0; // 0 = All, 1 = On hold, 2 = In progress, 3 = Delivered

  final List<_Parcel> _parcels = const [
    _Parcel(
      id: 'UBV-1024',
      title: 'Wireless headphones',
      description: 'From Douala warehouse · 2 items',
      category: _ParcelCategory.onlineOrder,
      state: _ParcelState.inProgress,
      date: 'Dec 10, 2026',
      price: '₱45,000',
    ),
    _Parcel(
      id: 'UBV-1025',
      title: 'Phone case + screen protector',
      description: 'From Yaounde store · 1 item',
      category: _ParcelCategory.onlineOrder,
      state: _ParcelState.onHold,
      date: 'Dec 08, 2026',
      price: '₱12,500',
    ),
    _Parcel(
      id: 'UBV-1026',
      title: 'Documents envelope',
      description: 'Manila → Cebu · 1.2 kg',
      category: _ParcelCategory.parcel,
      state: _ParcelState.delivered,
      date: 'Dec 05, 2026',
      price: '₱900',
    ),
    _Parcel(
      id: 'UBV-1027',
      title: 'Small gift box',
      description: 'Douala → Kribi · 3 kg',
      category: _ParcelCategory.parcel,
      state: _ParcelState.inProgress,
      date: 'Dec 11, 2026',
      price: '₱2,700',
    ),
    _Parcel(
      id: 'UBV-1028',
      title: 'Laptop charger',
      description: 'From online order · 1 item',
      category: _ParcelCategory.onlineOrder,
      state: _ParcelState.delivered,
      date: 'Nov 28, 2026',
      price: '₱8,000',
    ),
  ];

  // ── Category filter ────────────────────────────────────────────────
  List<_Parcel> get _categoryFiltered {
    if (_selectedCategory == 0) return _parcels;
    final target = _selectedCategory == 1
        ? _ParcelCategory.onlineOrder
        : _ParcelCategory.parcel;
    return _parcels.where((p) => p.category == target).toList();
  }

  // ── State filter (applied on top of category) ──────────────────────
  List<_Parcel> get _filteredParcels {
    final base = _categoryFiltered;
    if (_selectedState == 0) return base;
    final target = _stateForIndex(_selectedState);
    return base.where((p) => p.state == target).toList();
  }

  _ParcelState _stateForIndex(int index) {
    switch (index) {
      case 1:
        return _ParcelState.onHold;
      case 2:
        return _ParcelState.inProgress;
      case 3:
      default:
        return _ParcelState.delivered;
    }
  }

  // ── Counts for the state chips ─────────────────────────────────────
  int _countForState(int index) {
    if (index == 0) return _categoryFiltered.length;
    final target = _stateForIndex(index);
    return _categoryFiltered.where((p) => p.state == target).length;
  }

  @override
  Widget build(BuildContext context) {
    Config().init(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'My Parcels',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          // ── Top: Category chips (All / Online Order / Parcels) ──────
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                _CategoryChip(
                  label: 'All',
                  selected: _selectedCategory == 0,
                  onTap: () => setState(() {
                    _selectedCategory = 0;
                    _selectedState = 0; // reset state when category changes
                  }),
                ),
                const SizedBox(width: 8),
                _CategoryChip(
                  label: 'Online Order',
                  selected: _selectedCategory == 1,
                  onTap: () => setState(() {
                    _selectedCategory = 1;
                    _selectedState = 0;
                  }),
                ),
                const SizedBox(width: 8),
                _CategoryChip(
                  label: 'Parcels',
                  selected: _selectedCategory == 2,
                  onTap: () => setState(() {
                    _selectedCategory = 2;
                    _selectedState = 0;
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // ── Bottom: State chips with counts (all visible, no scroll) ──
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                _BadgedStateChip(
                  label: 'All',
                  count: _countForState(0),
                  selected: _selectedState == 0,
                  onTap: () => setState(() => _selectedState = 0),
                ),
                const SizedBox(
                  width: 12,
                ), // 👈 a bit more gap so badges don't collide
                _BadgedStateChip(
                  label: 'On hold',
                  count: _countForState(1),
                  selected: _selectedState == 1,
                  onTap: () => setState(() => _selectedState = 1),
                ),
                const SizedBox(width: 12),
                _BadgedStateChip(
                  label: 'In progress',
                  count: _countForState(2),
                  selected: _selectedState == 2,
                  onTap: () => setState(() => _selectedState = 2),
                ),
                const SizedBox(width: 12),
                _BadgedStateChip(
                  label: 'Delivered',
                  count: _countForState(3),
                  selected: _selectedState == 3,
                  onTap: () => setState(() => _selectedState = 3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ── Parcel list ────────────────────────────────────────────
          Expanded(
            child: _filteredParcels.isEmpty
                ? Center(
                    child: Text(
                      'No parcels in this category',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(15, 4, 15, 16),
                    itemCount: _filteredParcels.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _ParcelCard(parcel: _filteredParcels[index]);
                    },
                  ),
          ),
        ],
      ),
      // ── Blank bottom navigation bar ───────────────────────────
      bottomNavigationBar: Builder(
        builder: (context) {
          // Height of the system bottom inset (home indicator / gesture bar / nav bar).
          final bottomInset = MediaQuery.paddingOf(context).bottom;

          return SizedBox(
            height: bottomInset, // 👈 exactly the device's bottom bar height
            child: const ColoredBox(color: Colors.transparent),
          );
        },
      ),
    );
  }
}

// ── Category chip (top row) ─────────────────────────────────────────────

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Config.primaryColor : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 13,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}

// ── State chip with count badge (second row) ────────────────────────────

class _StateChip extends StatelessWidget {
  const _StateChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? Config.primaryColor.withOpacity(0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? Config.primaryColor : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                height: 1.2,
                color: selected ? Config.primaryColor : Colors.black87,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              constraints: const BoxConstraints(minWidth: 18),
              decoration: BoxDecoration(
                color: selected ? Config.primaryColor : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                '$count',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: selected ? Colors.white : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Parcel card ─────────────────────────────────────────────────────────

class _ParcelCard extends StatelessWidget {
  const _ParcelCard({required this.parcel});
  final _Parcel parcel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: ID + state badge
          Row(
            children: [
              Expanded(
                child: Text(
                  parcel.id,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              _StateBadge(state: parcel.state),
            ],
          ),
          const SizedBox(height: 8),

          // Title
          Text(
            parcel.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),

          // Description
          Text(
            parcel.description,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),

          // Footer: category + date + price
          Row(
            children: [
              _CategoryBadge(category: parcel.category),
              const Spacer(),
              Text(
                parcel.date,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ],
          ),
          if (parcel.price.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              parcel.price,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Config.primaryColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── State badge ─────────────────────────────────────────────────────────

class _StateBadge extends StatelessWidget {
  const _StateBadge({required this.state});
  final _ParcelState state;

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color color;
    late final IconData icon;
    switch (state) {
      case _ParcelState.onHold:
        label = 'On hold';
        color = Colors.orange.shade700;
        icon = Icons.pause_circle_outline;
        break;
      case _ParcelState.inProgress:
        label = 'In progress';
        color = Colors.blue.shade700;
        icon = Icons.local_shipping_outlined;
        break;
      case _ParcelState.delivered:
        label = 'Delivered';
        color = Colors.green.shade700;
        icon = Icons.check_circle_outline;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Category badge ──────────────────────────────────────────────────────

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.category});
  final _ParcelCategory category;

  @override
  Widget build(BuildContext context) {
    final isOnline = category == _ParcelCategory.onlineOrder;
    final label = isOnline ? 'Online Order' : 'Parcel';
    final color = isOnline ? Colors.purple.shade700 : Colors.teal.shade700;
    final icon = isOnline
        ? Icons.shopping_bag_outlined
        : Icons.inventory_2_outlined;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ── BadgedStateChip widget ──────────────────────────────────────────────────────
class _BadgedStateChip extends StatelessWidget {
  const _BadgedStateChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ── The chip itself (text only) ────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected
                  ? Config.primaryColor.withOpacity(0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? Config.primaryColor : Colors.grey.shade300,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                height: 1.2,
                color: selected ? Config.primaryColor : Colors.black87,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),

          // ── Corner badge ───────────────────────────────────────────
          if (count > 0)
            Positioned(
              right: -6,
              top: -6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                constraints: const BoxConstraints(minWidth: 16),
                decoration: BoxDecoration(
                  color: selected ? Config.primaryColor : Colors.grey.shade600,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: Text(
                  count > 99 ? '99+' : '$count',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
