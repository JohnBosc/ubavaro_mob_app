import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:ubavaro_mob_app/screens/community_page.dart';
import 'package:ubavaro_mob_app/screens/home_page.dart';
import 'package:ubavaro_mob_app/screens/message_page.dart';
import 'package:ubavaro_mob_app/screens/offer_page.dart';
import 'package:ubavaro_mob_app/screens/route_page.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int currentPage = 0;
  final PageController _page = PageController();

  // Page indices — keep these in one place so the PageView and
  // the bottom bar can never drift out of sync.
  static const int _kHome = 0;
  static const int _kMessages = 1;
  static const int _kRoutes = 2;
  static const int _kOffers = 3;
  static const int _kCommunity = 4;

  void _goTo(int page) {
    setState(() => currentPage = page);
    _page.animateToPage(
      page,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _openCreate() {
    // Create is an action, not a tab — show a modal or push a screen.
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) => const _CreateSheet(),
    );
    // Or: Navigator.push(context, MaterialPageRoute(builder: (_) => const CreatePage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _page,
        onPageChanged: (value) {
          setState(() => currentPage = value);
        },
        children: const <Widget>[
          HomePage(), // 0
          MessagePage(), // 1
          RoutePage(), // 2
          OfferPage(), // 3
          CommunityPage(), // 4
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent, // transparent bar
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64, // 👈 bounds the bar height
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: FontAwesomeIcons.house,
                    label: 'Home',
                    selected: currentPage == _kHome,
                    onTap: () => _goTo(_kHome),
                  ),
                  _NavItem(
                    icon: FontAwesomeIcons.comment,
                    label: 'Messages',
                    selected: currentPage == _kMessages,
                    onTap: () => _goTo(_kMessages),
                  ),

                  // Center: Create — big, elevated, opens a modal
                  _CreateButton(onTap: _openCreate),

                  _NavItem(
                    icon: FontAwesomeIcons.tag,
                    label: 'Offers',
                    selected: currentPage == _kOffers,
                    onTap: () => _goTo(_kOffers),
                  ),
                  _NavItem(
                    icon: FontAwesomeIcons.users,
                    label: 'Community',
                    selected: currentPage == _kCommunity,
                    onTap: () => _goTo(_kCommunity),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Bottom-bar items ────────────────────────────────────────────────────

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Teal when selected; otherwise onSurface (black in light, white in dark).
    final color = selected
        ? Config.primaryColor
        : Theme.of(context).colorScheme.onSurface;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(icon, size: 22, color: color),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: color,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  const _CreateButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Config.primaryColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 30),
          ),
        ),
      ),
    );
  }
}

// Placeholder for whatever the Create button should open.
class _CreateSheet extends StatelessWidget {
  const _CreateSheet();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            ListTile(
              leading: FaIcon(FontAwesomeIcons.box),
              title: Text('Create parcel'),
            ),
            ListTile(
              leading: FaIcon(FontAwesomeIcons.planeUp),
              title: Text('Create route'),
            ),
          ],
        ),
      ),
    );
  }
}
