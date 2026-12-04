import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class OfferPage extends StatefulWidget {
  const OfferPage({super.key});

  @override
  State<OfferPage> createState() => _OfferPageState();
}

class _Offer {
  const _Offer({
    required this.title,
    required this.description,
    required this.price,
    required this.time,
    required this.sender,
    this.avatarAsset = '',
    this.status = _OfferStatus.received,
  });

  final String title;
  final String description;
  final String price;
  final String time;
  final String sender;
  final String avatarAsset;
  final _OfferStatus status;
}

enum _OfferStatus { received, sent, accepted }

class _OfferPageState extends State<OfferPage> {
  int _selectedCategory = 0; // 0 = Received, 1 = Sent, 2 = Accepted

  final List<_Offer> _offers = const [
    _Offer(
      title: 'Manila → Yaounde',
      description: '46 kg parcel · Flexible dates',
      price: '₱750 / kg',
      time: '10:24 AM',
      sender: 'Jean Bosco',
      avatarAsset: 'assets/profiles/user.png',
      status: _OfferStatus.received,
    ),
    _Offer(
      title: 'Douala → Kribi',
      description: '12 kg parcel · Dec 10–12',
      price: '₱900 / kg',
      time: 'Yesterday',
      sender: 'Marie Claire',
      status: _OfferStatus.received,
    ),
    _Offer(
      title: 'Yaounde → Bafoussam',
      description: '8 kg parcel · Dec 05',
      price: '₱600 / kg',
      time: 'Monday',
      sender: 'You',
      status: _OfferStatus.sent,
    ),
    _Offer(
      title: 'Manila → Cebu',
      description: '20 kg parcel · This week',
      price: '₱1,200 / kg',
      time: 'Sunday',
      sender: 'You',
      status: _OfferStatus.sent,
    ),
    _Offer(
      title: 'Douala → Yaounde',
      description: '5 kg parcel · Accepted',
      price: '₱850 / kg',
      time: 'Last week',
      sender: 'Paul Nkeng',
      status: _OfferStatus.accepted,
    ),
  ];

  List<_Offer> get _filteredOffers {
    return _offers.where((o) {
      switch (_selectedCategory) {
        case 1:
          return o.status == _OfferStatus.sent;
        case 2:
          return o.status == _OfferStatus.accepted;
        case 0:
        default:
          return o.status == _OfferStatus.received;
      }
    }).toList();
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
          // ── Category chips ─────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 8),
            child: Row(
              children: [
                _CategoryChip(
                  label: 'Received',
                  selected: _selectedCategory == 0,
                  onTap: () => setState(() => _selectedCategory = 0),
                ),
                const SizedBox(width: 8),
                _CategoryChip(
                  label: 'Sent',
                  selected: _selectedCategory == 1,
                  onTap: () => setState(() => _selectedCategory = 1),
                ),
                const SizedBox(width: 8),
                _CategoryChip(
                  label: 'Accepted',
                  selected: _selectedCategory == 2,
                  onTap: () => setState(() => _selectedCategory = 2),
                ),
              ],
            ),
          ),

          // ── Offer list ─────────────────────────────────────────────
          Expanded(
            child: _filteredOffers.isEmpty
                ? Center(
                    child: Text(
                      'No ${_categoryLabel(_selectedCategory).toLowerCase()} offers',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  )
                : ListView.separated(
                    itemCount: _filteredOffers.length,
                    separatorBuilder: (_, __) => const Divider(
                      height: 1,
                      indent: 78,
                      endIndent: 15,
                      thickness: 0.5,
                    ),
                    itemBuilder: (context, index) {
                      return _OfferTile(offer: _filteredOffers[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  String _categoryLabel(int index) {
    switch (index) {
      case 1:
        return 'Sent';
      case 2:
        return 'Accepted';
      default:
        return 'Received';
    }
  }
}

// ── Category chip (same visual as the Messages page) ────────────────────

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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Config.primaryColor : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

// ── Offer tile ──────────────────────────────────────────────────────────

class _OfferTile extends StatelessWidget {
  const _OfferTile({required this.offer});
  final _Offer offer;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      leading: _buildAvatar(),
      title: Row(
        children: [
          Expanded(
            child: Text(
              offer.title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            offer.time,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              offer.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  offer.price,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Config.primaryColor,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '· ${offer.sender}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _StatusBadge(status: offer.status),
              ],
            ),
          ],
        ),
      ),
      onTap: () {
        // TODO: open offer detail
      },
    );
  }

  Widget _buildAvatar() {
    if (offer.avatarAsset.isNotEmpty) {
      return CircleAvatar(
        radius: 24,
        backgroundImage: AssetImage(offer.avatarAsset),
        onBackgroundImageError: (_, __) {},
      );
    }
    return CircleAvatar(
      radius: 24,
      backgroundColor: Config.primaryColor.withOpacity(0.15),
      child: Text(
        offer.sender[0].toUpperCase(),
        style: TextStyle(
          color: Config.primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 18,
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
    switch (status) {
      case _OfferStatus.received:
        label = 'Received';
        color = Colors.orange.shade700;
        break;
      case _OfferStatus.sent:
        label = 'Sent';
        color = Colors.blue.shade700;
        break;
      case _OfferStatus.accepted:
        label = 'Accepted';
        color = Colors.green.shade700;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}


// When a new message/offer arrives (e.g., from a stream, socket, or after fetching data), call:

// dart
// setState(() {
//   unreadMessages = newCount;
// });
// When the user opens Messages / Offers, clear the count:

// dart
// void _goTo(int page) {
//   setState(() {
//     currentPage = page;
//     if (page == _kMessages) unreadMessages = 0;
//     if (page == _kOffers) unseenOffers = 0;
//   });
//   _page.animateToPage(
//     page,
//     duration: const Duration(milliseconds: 500),
//     curve: Curves.easeInOut,
//   );
// }