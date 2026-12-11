import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class DigitalIdPage extends StatefulWidget {
  const DigitalIdPage({super.key});

  @override
  State<DigitalIdPage> createState() => _DigitalIdPageState();
}

class _DigitalIdPageState extends State<DigitalIdPage> {
  final ImagePicker _picker = ImagePicker();

  // ── Captured files ──────────────────────────────────────────────
  XFile? _idImage;
  XFile? _selfieImage;

  // ── Verified user (replace with real data later) ────────────────
  final Map<String, String> _user = {
    'name': 'Jean Bosco',
    'idNumber': 'P1234567A', // passport / national ID number
    'phone': '+63 812 345 6789',
    'birthdate': '12 Mar 1994',
    'nationality': 'Cameroonian',
    'gender': 'Male',
    'avatar': 'assets/profiles/user.png',
  };

  Future<void> _captureId() async {
    final file = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 1920,
    );
    if (file != null) {
      setState(() => _idImage = file);
    }
  }

  Future<void> _captureSelfie() async {
    final file = await _picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front, // 👈 front camera for selfie
      imageQuality: 85,
      maxWidth: 1080,
    );
    if (file != null) {
      setState(() => _selfieImage = file);
    }
  }

  void _submit() {
    if (_idImage == null) {
      _showSnack('Please capture your Passport or National ID.');
      return;
    }
    if (_selfieImage == null) {
      _showSnack('Please capture a realtime selfie.');
      return;
    }

    final payload = {
      'idNumber': _user['idNumber'],
      'idImagePath': _idImage!.path,
      'selfiePath': _selfieImage!.path,
    };
    debugPrint('Verification submitted: $payload');
    _showSnack('Submitted for verification. We will review shortly.');
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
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
        // Default leading = back button → returns to Home.
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Digital ID',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(15, 8, 15, 24),
        children: [
          // ── Verified profile card ──────────────────────────────
          _verifiedProfileCard(),
          const SizedBox(height: 20),

          // ── Capture sections ───────────────────────────────────
          const Text(
            'Identity verification',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),

          _captureCard(
            title: 'Passport or National ID',
            subtitle: 'Snap a clear photo of the photo page',
            icon: Icons.badge_outlined,
            captured: _idImage,
            onCapture: _captureId,
          ),
          const SizedBox(height: 12),

          _captureCard(
            title: 'Realtime selfie',
            subtitle: 'Use the front camera, face clearly visible',
            icon: Icons.person_outline,
            captured: _selfieImage,
            onCapture: _captureSelfie,
          ),

          const SizedBox(height: 20),

          // ── Submit ─────────────────────────────────────────────
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Config.primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Submit for verification',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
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

  // ── Verified profile card ────────────────────────────────────────
  Widget _verifiedProfileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Config.primaryColor.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Config.primaryColor.withOpacity(0.25)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: AssetImage(_user['avatar']!),
                onBackgroundImageError: (_, __) {},
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _user['name']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const _VerifiedBadge(),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, thickness: 0.5),
          const SizedBox(height: 12),
          _detailRow('ID / Passport No.', _user['idNumber']!),
          _detailRow('Phone', _user['phone']!),
          _detailRow('Birthdate', _user['birthdate']!),
          _detailRow('Nationality', _user['nationality']!),
          _detailRow('Gender', _user['gender']!),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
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

  // ── Capture card with preview ────────────────────────────────────
  Widget _captureCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required XFile? captured,
    required VoidCallback onCapture,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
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
              Icon(icon, size: 20, color: Config.primaryColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              // Camera button
              IconButton(
                onPressed: onCapture,
                tooltip: 'Open camera',
                icon: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Config.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 10),

          // Uploaded preview (or empty placeholder)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: captured != null
                ? Image.file(
                    File(captured.path),
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: double.infinity,
                    height: 110,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.grey.shade300,
                        style: BorderStyle.solid,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.image_outlined,
                          size: 28,
                          color: Colors.grey.shade500,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'No photo uploaded yet',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),

          if (captured != null) ...[
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onCapture,
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('Retake'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Verified badge ──────────────────────────────────────────────────────

class _VerifiedBadge extends StatelessWidget {
  const _VerifiedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified, size: 14, color: Colors.green.shade700),
          const SizedBox(width: 4),
          Text(
            'Verified user',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.green.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
