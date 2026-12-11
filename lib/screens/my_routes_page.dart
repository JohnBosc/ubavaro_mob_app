import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class MyRoutesPage extends StatefulWidget {
  const MyRoutesPage({super.key});

  @override
  State<MyRoutesPage> createState() => _MyRoutesPageState();
}

enum _RouteState { onHold, inProgress, completed }

class _Route {
  const _Route({
    required this.from,
    required this.to,
    required this.date,
    required this.state,
    this.departureTime = '',
    this.pricePerKg = '',
    this.capacityKg = 0,
  });

  final String from;
  final String to;
  final String date;
  final _RouteState state;
  final String departureTime;
  final String pricePerKg;
  final double capacityKg;
}

class _MyRoutesPageState extends State<MyRoutesPage> {
  int _selectedCategory =
      0; // 0 = All, 1 = On hold, 2 = In progress, 3 = Completed

  final List<_Route> _routes = const [
    _Route(
      from: 'Manila',
      to: 'Yaounde',
      date: 'Dec 10, 2026',
      state: _RouteState.inProgress,
      departureTime: '08:30',
      pricePerKg: '₱750',
      capacityKg: 40,
    ),
    _Route(
      from: 'Douala',
      to: 'Kribi',
      date: 'Dec 12, 2026',
      state: _RouteState.onHold,
      departureTime: '10:00',
      pricePerKg: '₱900',
      capacityKg: 20,
    ),
    _Route(
      from: 'Yaounde',
      to: 'Bafoussam',
      date: 'Dec 05, 2026',
      state: _RouteState.completed,
      departureTime: '06:15',
      pricePerKg: '₱600',
      capacityKg: 15,
    ),
    _Route(
      from: 'Manila',
      to: 'Cebu',
      date: 'Dec 20, 2026',
      state: _RouteState.inProgress,
      departureTime: '09:45',
      pricePerKg: '₱1,200',
      capacityKg: 50,
    ),
    _Route(
      from: 'Douala',
      to: 'Yaounde',
      date: 'Nov 28, 2026',
      state: _RouteState.completed,
      departureTime: '07:00',
      pricePerKg: '₱850',
      capacityKg: 30,
    ),
  ];

  List<_Route> get _filteredRoutes {
    if (_selectedCategory == 0) return _routes;
    final target = _stateForIndex(_selectedCategory);
    return _routes.where((r) => r.state == target).toList();
  }

  _RouteState _stateForIndex(int index) {
    switch (index) {
      case 1:
        return _RouteState.onHold;
      case 2:
        return _RouteState.inProgress;
      case 3:
      default:
        return _RouteState.completed;
    }
  }

  int _countForState(int index) {
    if (index == 0) return _routes.length;
    final target = _stateForIndex(index);
    return _routes.where((r) => r.state == target).length;
  }

  void _createNewRoute() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) => const SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Create new route (coming soon)',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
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
        // Keep default leading (back arrow) so the user can return home.
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'My Routes',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _createNewRoute,
            tooltip: 'Create new route',
            icon: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Config.primaryColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 22),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Category chips band ─────────────────────────────────────
          // Fixed-height band directly under the app bar.
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 4),
            child: SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                children: [
                  _BadgedStateChip(
                    label: 'All',
                    count: _countForState(0),
                    selected: _selectedCategory == 0,
                    onTap: () => setState(() => _selectedCategory = 0),
                  ),
                  const SizedBox(width: 12),
                  _BadgedStateChip(
                    label: 'On hold',
                    count: _countForState(1),
                    selected: _selectedCategory == 1,
                    onTap: () => setState(() => _selectedCategory = 1),
                  ),
                  const SizedBox(width: 12),
                  _BadgedStateChip(
                    label: 'In progress',
                    count: _countForState(2),
                    selected: _selectedCategory == 2,
                    onTap: () => setState(() => _selectedCategory = 2),
                  ),
                  const SizedBox(width: 12),
                  _BadgedStateChip(
                    label: 'Completed',
                    count: _countForState(3),
                    selected: _selectedCategory == 3,
                    onTap: () => setState(() => _selectedCategory = 3),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1, thickness: 0.5),

          // ── Route list ─────────────────────────────────────────────
          Expanded(
            child: _filteredRoutes.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.alt_route,
                          size: 48,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No routes in this category',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 12),
                        TextButton.icon(
                          onPressed: _createNewRoute,
                          icon: const Icon(Icons.add),
                          label: const Text('Create a route'),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(15, 12, 15, 16),
                    itemCount: _filteredRoutes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _RouteCard(route: _filteredRoutes[index]);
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

// ── Category chip with overlapping count badge ──────────────────────────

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

// ── Route card ──────────────────────────────────────────────────────────

class _RouteCard extends StatelessWidget {
  const _RouteCard({required this.route});
  final _Route route;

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
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        route.from,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(
                        Icons.arrow_forward,
                        size: 16,
                        color: Colors.grey,
                      ),
                    ),
                    Flexible(
                      child: Text(
                        route.to,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              _StateBadge(state: route.state),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _info(Icons.event, route.date),
              if (route.departureTime.isNotEmpty) ...[
                const SizedBox(width: 12),
                _info(Icons.access_time, route.departureTime),
              ],
            ],
          ),
          if (route.pricePerKg.isNotEmpty || route.capacityKg > 0) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                if (route.pricePerKg.isNotEmpty)
                  _info(Icons.payments_outlined, '${route.pricePerKg}/kg'),
                if (route.capacityKg > 0) ...[
                  const SizedBox(width: 12),
                  _info(
                    Icons.scale_outlined,
                    '${route.capacityKg.toStringAsFixed(0)} kg',
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _info(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
      ],
    );
  }
}

// ── State badge ─────────────────────────────────────────────────────────

class _StateBadge extends StatelessWidget {
  const _StateBadge({required this.state});
  final _RouteState state;

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color color;
    late final IconData icon;
    switch (state) {
      case _RouteState.onHold:
        label = 'On hold';
        color = Colors.orange.shade700;
        icon = Icons.pause_circle_outline;
        break;
      case _RouteState.inProgress:
        label = 'In progress';
        color = Colors.blue.shade700;
        icon = Icons.local_shipping_outlined;
        break;
      case _RouteState.completed:
        label = 'Completed';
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
