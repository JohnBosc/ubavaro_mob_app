import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class RouteDetailsPage extends StatelessWidget {
  const RouteDetailsPage({
    super.key,
    required this.departure,
    required this.arrival,
    required this.collectBy,
    required this.arrivalDate,
    required this.kilograms,
    required this.pricePerKg,
    required this.username,
    this.avatarAsset = 'assets/profiles/user.png',
    this.collectionCity = 'Manila, Philippines',
    this.deliveryCity = 'Yaounde, Cameroon',
    this.paymentMethods = const ['Cash', 'Bank Transfer', 'Digital Wallet'],
    this.additionalInfo = '',
  });

  final String departure;
  final String arrival;
  final String collectBy;
  final String arrivalDate;
  final double kilograms;
  final double pricePerKg;
  final String username;
  final String avatarAsset;
  final String collectionCity;
  final String deliveryCity;
  final List<String> paymentMethods;
  final String additionalInfo;

  // ── Share text ─────────────────────────────────────────────────
  String get _shareText =>
      'Route: $departure → $arrival\n'
      'Collect by: $collectBy\n'
      'Arrival: $arrivalDate\n'
      'Weight: ${kilograms.toStringAsFixed(1)} kg\n'
      'Price: ₱${pricePerKg.toStringAsFixed(2)}/kg\n'
      'Posted by: $username\n'
      'Payment: ${paymentMethods.join(', ')}\n'
      'Collection: $collectionCity\n'
      'Delivery: $deliveryCity';

  // ── Actions ────────────────────────────────────────────────────
  void _shareRoute() {
    Share.share(_shareText, subject: 'Ubavaro route $departure → $arrival');
  }

  // 👇 context is now a required parameter
  void _copyRoute(BuildContext context) {
    Clipboard.setData(ClipboardData(text: _shareText));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Route details copied')));
  }

  // 👇 context is now a required parameter
  void _createParcel(BuildContext context) {
    // TODO: replace with real navigation
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (_) => CreateParcelPage(route: this)),
    // );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Create parcel for this route (coming soon)'),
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
        // Default leading = back arrow → returns to Home.
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Route details',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _copyRoute(context), // pass context
            tooltip: 'Copy route',
            icon: const Icon(Icons.copy_outlined, color: Colors.black87),
          ),
          IconButton(
            onPressed: _shareRoute,
            tooltip: 'Share route',
            icon: const Icon(Icons.share_outlined, color: Colors.black87),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(15, 8, 15, 24),
        children: [
          // ── Route header ──────────────────────────────────────────
          _routeHeader(),
          const SizedBox(height: 16),

          // ── Poster ────────────────────────────────────────────────
          _posterRow(),
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 0.5),
          const SizedBox(height: 16),

          // ── Dates & weight ────────────────────────────────────────
          _sectionTitle('Schedule & capacity'),
          const SizedBox(height: 10),
          _infoRow(Icons.event_available, 'Latest collection date', collectBy),
          _infoRow(Icons.flight_land, 'Arrival date', arrivalDate),
          _infoRow(
            Icons.scale_outlined,
            'Weight available',
            '${kilograms.toStringAsFixed(1)} kg',
          ),
          _infoRow(
            Icons.payments_outlined,
            'Price per kg',
            '₱${pricePerKg.toStringAsFixed(2)}',
          ),

          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 0.5),
          const SizedBox(height: 16),

          // ── Cities ────────────────────────────────────────────────
          _sectionTitle('Pickup & delivery'),
          const SizedBox(height: 10),
          _infoRow(Icons.warehouse_outlined, 'Collection city', collectionCity),
          _infoRow(Icons.location_on_outlined, 'Delivery city', deliveryCity),

          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 0.5),
          const SizedBox(height: 16),

          // ── Payment methods ───────────────────────────────────────
          _sectionTitle('Accepted payment methods'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: paymentMethods.map(_paymentChip).toList(),
          ),

          if (additionalInfo.trim().isNotEmpty) ...[
            const SizedBox(height: 16),
            const Divider(height: 1, thickness: 0.5),
            const SizedBox(height: 16),
            _sectionTitle('Additional information'),
            const SizedBox(height: 10),
            Text(
              additionalInfo,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ],

          const SizedBox(height: 24),

          // ── Primary action: create parcel ─────────────────────────
          SizedBox(
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () => _createParcel(context), // pass context
              icon: const Icon(Icons.inventory_2_outlined, size: 20),
              label: const Text(
                'Create a parcel for this route',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Config.primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // ── Secondary action: share ───────────────────────────────
          SizedBox(
            height: 48,
            child: OutlinedButton.icon(
              onPressed: _shareRoute,
              icon: const Icon(Icons.share_outlined, size: 20),
              label: const Text(
                'Share this route',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Config.primaryColor,
                side: BorderSide(color: Config.primaryColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Sub-widgets ─────────────────────────────────────────────────

  Widget _routeHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Config.primaryColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Config.primaryColor.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'From',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                ),
                Text(
                  departure,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward, color: Colors.grey.shade500),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'To',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                ),
                Text(
                  arrival,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _posterRow() {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage(avatarAsset),
          onBackgroundImageError: (_, __) {},
        ),
        const SizedBox(width: 10),
        // 👇 Wrapped in Expanded so long usernames don't overflow.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Posted by',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              Text(
                username,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade600),
          const SizedBox(width: 10),
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentChip(String method) {
    IconData icon;
    switch (method.toLowerCase()) {
      case 'cash':
        icon = Icons.payments_outlined;
        break;
      case 'bank transfer':
        icon = Icons.account_balance_outlined;
        break;
      case 'digital wallet':
        icon = Icons.account_balance_wallet_outlined;
        break;
      default:
        icon = Icons.credit_card_outlined;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Config.primaryColor.withOpacity(0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Config.primaryColor.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Config.primaryColor),
          const SizedBox(width: 5),
          Text(
            method,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Config.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
