import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({super.key, required this.social, required this.label});

  final String social;
  final String label;

  @override
  Widget build(BuildContext context) {
    // Read size directly from MediaQuery — never from a global set during build.
    final double width = MediaQuery.of(context).size.width * 0.8;

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          width: 1,
          color: Colors.grey.shade300, // 👈 grey border instead of black
        ),
      ),
      onPressed: () {},
      child: SizedBox(
        width: width,
        height: 40,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              'assets/$social.svg.webp',
              width: 28,
              height: 28,
              // If the asset fails to load, show a red icon so you know it's the asset.
              errorBuilder: (context, error, stackTrace) {
                debugPrint('SocialButton image error ($social): $error');
                return const Icon(Icons.error, color: Colors.red, size: 28);
              },
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                capitalizeFirstAndLastWord(label),
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
