import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class OfferPage extends StatefulWidget {
  const OfferPage({super.key});

  @override
  State<OfferPage> createState() => _OfferPageState();
}

enum _OfferDirection { received, sent }

enum _OfferStatus { pending, accepted, rejected }

class _Offer {
  const _Offer({
    required this.title,
    required this.description,
    required this.price,
    required this.time,
    required this.sender,
    required this.direction,
    required this.status,
    this.avatarAsset = '',
  });

  final String title;
  final String description;
  final String price;
  final String time;
  final String sender;
  final _OfferDirection direction;
  final _OfferStatus status;
  final String avatarAsset;
}

class _OfferPageState extends State<OfferPage> {
  // ── Selection state ────────────────────────────────────────────
  _OfferDirection _direction = _OfferDirection.received;
  _OfferStatus? _subFilter; // null = All

  final List<_Offer> _offers = const [
    // ── Received offers ──────────────────────────────────────────
    _Offer(
      title: 'Manila → Yaounde',
      description: '46 kg parcel · Flexible dates',
      price: '₱750 / kg',
      time: '10:24 AM',
      sender: 'Jean Bosco',
      avatarAsset: 'assets/profiles/user.png',
      direction: _OfferDirection.received,
      status: _OfferStatus.pending,
    ),
    _Offer(
      title: 'Douala → Kribi',
      description: '12 kg parcel · Dec 10–12',
      price: '₱900 / kg',
      time: 'Yesterday',
      sender: 'Marie Claire',
      direction: _OfferDirection.received,
      status: _OfferStatus.accepted,
    ),
    _Offer(
      title: 'Bafoussam → Douala',
      description: '9 kg parcel · Dec 15',
      price: '₱700 / kg',
      time: '2 days ago',
      sender: 'Paul Nkeng',
      direction: _OfferDirection.received,
      status: _OfferStatus.rejected,
    ),
    _Offer(
      title: 'Yaounde → Bafoussam',
      description: '7 kg parcel · Dec 18',
      price: '₱650 / kg',
      time: '3 days ago',
      sender: 'Alice Mbah',
      direction: _OfferDirection.received,
      status: _OfferStatus.accepted,
    ),

    // ── Sent offers ──────────────────────────────────────────────
    _Offer(
      title: 'Yaounde → Bafoussam',
      description: '8 kg parcel · Dec 05',
      price: '₱600 / kg',
      time: 'Monday',
      sender: 'You',
      direction: _OfferDirection.sent,
      status: _OfferStatus.pending,
    ),
    _Offer(
      title: 'Manila → Cebu',
      description: '20 kg parcel · This week',
      price: '₱1,200 / kg',
      time: 'Sunday',
      sender: 'You',
      direction: _OfferDirection.sent,
      status: _OfferStatus.accepted,
    ),
    _Offer(
      title: 'Douala → Yaounde',
      description: '5 kg parcel · Last week',
      price: '₱850 / kg',
      time: 'Last week',
      sender: 'You',
      direction: _OfferDirection.sent,
      status: _OfferStatus.rejected,
    ),
  ];

  // ── Filtering ──────────────────────────────────────────────────
  List<_Offer> get _filteredOffers {
    return _offers.where((o) {
      if (o.direction != _direction) return false;
      if (_subFilter == null) return true;
      return o.status == _subFilter;
    }).toList();
  }

  int _countFor(_OfferStatus? status) {
    return _offers
        .where(
          (o) =>
              o.direction == _direction &&
              (status == null || o.status == status),
        )
        .length;
  }

  void _selectDirection(_OfferDirection d) {
    setState(() {
      _direction = d;
      _subFilter = null; // reset sub-filter when switching direction
    });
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
        automaticallyImplyLeading: false,
        title: const Text(
          'Offers',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          // ── Primary direction tabs (Received / Sent) ──────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  _DirectionTab(
                    label: 'Received',
                    selected: _direction == _OfferDirection.received,
                    onTap: () => _selectDirection(_OfferDirection.received),
                  ),
                  _DirectionTab(
                    label: 'Sent',
                    selected: _direction == _OfferDirection.sent,
                    onTap: () => _selectDirection(_OfferDirection.sent),
                  ),
                ],
              ),
            ),
          ),

          // ── Sub-category chips (All / Pending / Accepted / Rejected) ─
          SizedBox(
            height: 34,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                _BadgedChip(
                  label: 'All',
                  count: _countFor(null),
                  selected: _subFilter == null,
                  onTap: () => setState(() => _subFilter = null),
                ),
                const SizedBox(width: 10),
                _BadgedChip(
                  label: 'Pending',
                  count: _countFor(_OfferStatus.pending),
                  selected: _subFilter == _OfferStatus.pending,
                  onTap: () =>
                      setState(() => _subFilter = _OfferStatus.pending),
                ),
                const SizedBox(width: 10),
                _BadgedChip(
                  label: 'Accepted',
                  count: _countFor(_OfferStatus.accepted),
                  selected: _subFilter == _OfferStatus.accepted,
                  onTap: () =>
                      setState(() => _subFilter = _OfferStatus.accepted),
                ),
                const SizedBox(width: 10),
                _BadgedChip(
                  label: 'Rejected',
                  count: _countFor(_OfferStatus.rejected),
                  selected: _subFilter == _OfferStatus.rejected,
                  onTap: () =>
                      setState(() => _subFilter = _OfferStatus.rejected),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ── Offer list ─────────────────────────────────────────────
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _filteredOffers.isEmpty
                  ? _emptyState()
                  : ListView.separated(
                      key: ValueKey('$_direction-$_subFilter'),
                      padding: const EdgeInsets.fromLTRB(15, 4, 15, 16),
                      itemCount: _filteredOffers.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return _OfferCard(offer: _filteredOffers[index]);
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      key: const ValueKey('empty'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_outlined, size: 48, color: Colors.grey.shade400),
          const SizedBox(height: 8),
          Text(
            'No offers here yet',
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

// ── Direction tab (Received / Sent) ─────────────────────────────────────

class _DirectionTab extends StatelessWidget {
  const _DirectionTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              color: selected ? Config.primaryColor : Colors.black54,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Sub-category chip with badge count ──────────────────────────────────

class _BadgedChip extends StatelessWidget {
  const _BadgedChip({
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
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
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
                color: selected ? Config.primaryColor : Colors.black87,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
          if (count > 0)
            Positioned(
              right: -5,
              top: -5,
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

// ── Offer card ──────────────────────────────────────────────────────────

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.offer});
  final _Offer offer;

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
          // ── Header: avatar + sender + time + status ──────────────
          Row(
            children: [
              _avatar(),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer.sender,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      offer.time,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              _StatusBadge(status: offer.status),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, thickness: 0.5),
          const SizedBox(height: 10),

          // ── Route title ──────────────────────────────────────────
          Row(
            children: [
              Icon(Icons.alt_route, size: 16, color: Config.primaryColor),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  offer.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            offer.description,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),

          // ── Footer: price + action hint ──────────────────────────
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Config.primaryColor.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  offer.price,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Config.primaryColor,
                  ),
                ),
              ),
              const Spacer(),
              if (offer.direction == _OfferDirection.received &&
                  offer.status == _OfferStatus.pending)
                _ActionButton(
                  label: 'Respond',
                  filled: true,
                  onTap: () {
                    // TODO: open accept / reject sheet
                  },
                )
              else
                _ActionButton(
                  label: 'View details',
                  filled: false,
                  onTap: () {
                    // TODO: open offer detail
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _avatar() {
    if (offer.avatarAsset.isNotEmpty) {
      return CircleAvatar(
        radius: 20,
        backgroundImage: AssetImage(offer.avatarAsset),
        onBackgroundImageError: (_, __) {},
      );
    }
    return CircleAvatar(
      radius: 20,
      backgroundColor: Config.primaryColor.withOpacity(0.15),
      child: Text(
        offer.sender[0].toUpperCase(),
        style: TextStyle(
          color: Config.primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}

// ── Small action button ─────────────────────────────────────────────────

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final String label;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: filled
          ? ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: Config.primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: Config.primaryColor,
                side: BorderSide(color: Config.primaryColor),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
    );
  }
}

// ── Status badge ────────────────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});
  final _OfferStatus status;

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color color;
    late final IconData icon;
    switch (status) {
      case _OfferStatus.pending:
        label = 'Pending';
        color = Colors.orange.shade700;
        icon = Icons.hourglass_top;
        break;
      case _OfferStatus.accepted:
        label = 'Accepted';
        color = Colors.green.shade700;
        icon = Icons.check_circle_outline;
        break;
      case _OfferStatus.rejected:
        label = 'Rejected';
        color = Colors.red.shade700;
        icon = Icons.cancel_outlined;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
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
