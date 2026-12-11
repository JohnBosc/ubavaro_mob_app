import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ubavaro_mob_app/screens/route_details_page.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class RouteCard extends StatelessWidget {
  const RouteCard({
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
    this.onShare,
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
  final VoidCallback? onShare;

  String get _shareText =>
      'Route: $departure → $arrival\n'
      'Collect by: $collectBy\n'
      'Arrival: $arrivalDate\n'
      'Weight: ${kilograms.toStringAsFixed(0)} kg\n'
      'Price: ₱${pricePerKg.toStringAsFixed(0)}/kg\n'
      'Posted by: $username';

  void _openDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RouteDetailsPage(
          departure: departure,
          arrival: arrival,
          collectBy: collectBy,
          arrivalDate: arrivalDate,
          kilograms: kilograms,
          pricePerKg: pricePerKg,
          username: username,
          avatarAsset: avatarAsset,
          collectionCity: collectionCity,
          deliveryCity: deliveryCity,
          paymentMethods: paymentMethods,
          additionalInfo: additionalInfo,
        ),
      ),
    );
  }

  void _share(BuildContext context) {
    if (onShare != null) {
      onShare!();
      return;
    }
    Share.share(_shareText, subject: 'Ubavaro route $departure → $arrival');
  }

  void _copy(BuildContext context) {
    Clipboard.setData(ClipboardData(text: _shareText));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Route copied')));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openDetails(context),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundImage: AssetImage(avatarAsset),
                      onBackgroundImageError: (_, __) {},
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        username,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Share menu (copy / share)
                    PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'share') _share(context);
                        if (value == 'copy') _copy(context);
                      },
                      icon: const Icon(Icons.more_vert, color: Colors.black54),
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'share',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(Icons.share_outlined),
                            title: Text('Share route'),
                          ),
                        ),
                        PopupMenuItem(
                          value: 'copy',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(Icons.copy_outlined),
                            title: Text('Copy route'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                Divider(color: Colors.grey.shade300, height: 1),
                const SizedBox(height: 12),

                // From → To
                Row(
                  children: [
                    _stop('From', departure),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(
                        Icons.arrow_forward,
                        color: Colors.grey,
                        size: 18,
                      ),
                    ),
                    _stop('To', arrival, alignEnd: true),
                  ],
                ),

                const SizedBox(height: 12),
                Divider(color: Colors.grey.shade300, height: 1),
                const SizedBox(height: 12),

                // Details
                _detailRow('Collect by', collectBy, valueColor: Colors.red),
                _detailRow('Arrival date', arrivalDate),
                _detailRow('Weight', '${kilograms.toStringAsFixed(1)} kg'),
                _detailRow('Price / kg', '₱${pricePerKg.toStringAsFixed(2)}'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _stop(String label, String value, {bool alignEnd = false}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: alignEnd
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
            textAlign: alignEnd ? TextAlign.end : TextAlign.start,
          ),
        ],
      ),
    );
  }

  Widget _detailRow(
    String label,
    String value, {
    Color valueColor = Colors.black,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
