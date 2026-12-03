import 'package:flutter/material.dart';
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
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent, // 👈 transparent background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300), // grey border
      ),
      child: Material(
        color: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header: avatar + username + share ──────────────────────
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage(avatarAsset),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      username,
                      style: const TextStyle(
                        color: Colors.black, // black
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    onPressed: onShare,
                    icon: const Icon(
                      Icons.share,
                      color: Colors.black54, // grey
                      size: 20,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    tooltip: 'Share',
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Divider(color: Colors.grey.shade300, height: 1),
              const SizedBox(height: 12),

              // ── Route: Departure → Arrival ─────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // extremes
                children: [
                  _Stop(label: 'From', value: departure),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.arrow_forward,
                      color: Colors.grey,
                      size: 18,
                    ),
                  ),
                  _Stop(
                    label: 'To',
                    value: arrival,
                    alignEnd: true, // 👈 right-aligned
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Divider(color: Colors.grey.shade300, height: 1),
              const SizedBox(height: 12),

              // ── Details ────────────────────────────────────────────────
              _DetailRow(
                label: 'Collect by',
                value: collectBy,
                valueColor: Colors.red, // red collect date
              ),
              const SizedBox(height: 6),
              _DetailRow(label: 'Arrival date', value: arrivalDate),
              const SizedBox(height: 6),
              _DetailRow(
                label: 'Weight',
                value: '${kilograms.toStringAsFixed(1)} kg',
              ),
              const SizedBox(height: 6),
              _DetailRow(
                label: 'Price(₱) / kg',
                value: '${pricePerKg.toStringAsFixed(2)}',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Small helper widgets ────────────────────────────────────────────────

class _Stop extends StatelessWidget {
  const _Stop({
    required this.label,
    required this.value,
    this.alignEnd = false,
  });
  final String label;
  final String value;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: alignEnd
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.grey, fontSize: 11), // 👈 grey
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black, // 👈 black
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
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor = Colors.black, // default black
  });
  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.grey, fontSize: 13), // grey
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor, // red for collect date, black otherwise
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
