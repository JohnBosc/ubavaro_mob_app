import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ubavaro_mob_app/components/route_card.dart';
import 'package:ubavaro_mob_app/utils/config.dart';
import 'package:ubavaro_mob_app/components/advert_slider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _SearchBarDelegate extends SliverPersistentHeaderDelegate {
  _SearchBarDelegate({required this.child, this.height = 55});

  final Widget child;
  final double height;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white, // 👈 opaque so content scrolls *under* it
      padding: const EdgeInsets.symmetric(horizontal: 15),
      alignment: Alignment.center,
      child: child,
    );
  }

  @override
  bool shouldRebuild(_SearchBarDelegate oldDelegate) {
    return oldDelegate.child != child || oldDelegate.height != height;
  }
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> module = [
    {"icon": FontAwesomeIcons.box, "module": "My Parcels"},
    {"icon": FontAwesomeIcons.planeUp, "module": "My Routes"},
    {"icon": FontAwesomeIcons.cartShopping, "module": "Order Online"},
    {"icon": FontAwesomeIcons.idCard, "module": "Digital ID"},
  ];
  @override
  Widget build(BuildContext context) {
    Config().init(context);
    return Scaffold(
      backgroundColor: Colors.white, // match the header's color
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header row (scrolls away) ──────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Image.asset(
                      'assets/ubavaro_app.png',
                      height: 25,
                      fit: BoxFit.contain,
                      errorBuilder: (_, e, __) {
                        debugPrint('Icon error: $e');
                        return const Icon(
                          Icons.error,
                          color: Colors.red,
                          size: 18,
                        );
                      },
                    ),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text(
                              'Hello,',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.deepOrangeAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Jean Bosco',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 8),
                        const CircleAvatar(
                          radius: 22,
                          backgroundImage: AssetImage(
                            'assets/profiles/user.png',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(child: Config.spaceMedium(context)),

            // ── Time + date (scrolls away) ─────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const <Widget>[
                    Text('', style: TextStyle(fontSize: 16)),
                    Text('Wed - Dec 02, 2026', style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(child: Config.spaceSmall(context)),

            // ── SEARCH BAR — pins when it hits the top ─────────────────
            SliverPersistentHeader(
              pinned: true, // 👈 stays fixed once it reaches the top
              delegate: _SearchBarDelegate(
                height: 55,
                child: _buildSearchBar(context),
              ),
            ),

            // ── Everything below (scrolls) ─────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: 12),
                  const AdvertSlider(),
                  const SizedBox(height: 24),
                  Config.spaceSmall(context),

                  // Module listing
                  SizedBox(
                    height: Config.heightSize! * 0.05,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: List<Widget>.generate(module.length, (index) {
                        return Card(
                          margin: const EdgeInsets.only(right: 20),
                          color: const Color(0xFF00695C),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: <Widget>[
                                FaIcon(
                                  module[index]['icon'],
                                  color: Colors.white,
                                  size: 16, // 👈 match the text size
                                ),
                                const SizedBox(width: 8), // 👈 tighter gap
                                Text(
                                  module[index]['module'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  Config.spaceSmall(context),

                  // "Posts" + "Display all Routes"
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Posts',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          // navigate to all routes
                        },
                        child: Text(
                          'Display all Routes',
                          style: TextStyle(
                            fontSize: 13,
                            color: Config.primaryColor,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                            decorationColor: Config.primaryColor,
                            decorationThickness: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Config.spaceSmall(context),

                  // Route card, Make route card automatically disappears 5 days after arrival date
                  RouteCard(
                    departure: 'Manila',
                    arrival: 'Yaounde',
                    collectBy: 'Dec 08, 2026',
                    arrivalDate: 'Dec 10, 2026',
                    kilograms: 46,
                    pricePerKg: 750,
                    username: 'User 1',
                    avatarAsset: 'assets/profiles/user.png',
                    onShare: () {
                      // Share.share(...)
                    },
                  ),

                  const SizedBox(height: 24),

                  Config.spaceSmall(context),

                  // Route card, Make route card automatically disappears 5 days after arrival date
                  RouteCard(
                    departure: 'Douala',
                    arrival: 'Manila',
                    collectBy: 'Dec 18, 2026',
                    arrivalDate: 'Dec 20, 2026',
                    kilograms: 23,
                    pricePerKg: 850,
                    username: 'User 2',
                    avatarAsset: 'assets/profiles/user.png',
                    onShare: () {
                      // Share.share(...)
                    },
                  ),

                  const SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildSearchBar(BuildContext context) {
  return Container(
    height: 55,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: const Color(0xFFD6D3D1)),
    ),
    child: Row(
      children: [
        const Icon(Icons.search, size: 25, color: Colors.black),
        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Search Routes',
              border: InputBorder.none,
              isDense: true,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.tune, size: 20, color: Colors.black),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {
            // open filter options
          },
        ),
      ],
    ),
  );
}
