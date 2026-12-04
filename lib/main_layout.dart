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

  // int get unreadMessages => null;
  // int get unseenOffers => null;
  int unreadMessages = 3; // example initial values
  int unseenOffers = 5;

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
        children: <Widget>[
          HomePage(), // 0
          MessagePage(onBackToHome: () => _goTo(_kHome)),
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
            height: 64, // bounds the bar height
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
                    badgeCount: unreadMessages, //int field in your State
                  ),

                  // Center: Create — big, elevated, opens a modal
                  _CreateButton(onTap: _openCreate),

                  _NavItem(
                    icon: FontAwesomeIcons.tag,
                    label: 'Offers',
                    selected: currentPage == _kOffers,
                    onTap: () => _goTo(_kOffers),
                    badgeCount: unseenOffers, //int field in your State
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
    this.badgeCount = 0, // new
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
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
              // Stack so the badge can sit over the icon
              Stack(
                clipBehavior: Clip.none,
                children: [
                  FaIcon(icon, size: 22, color: color),
                  if (badgeCount > 0)
                    Positioned(
                      right: -6,
                      top: -6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        constraints: const BoxConstraints(minWidth: 16),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          badgeCount > 99 ? '99+' : '$badgeCount',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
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
