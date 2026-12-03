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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Image.asset(
                    'assets/ubavaro_app.png',
                    height: 32,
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
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: AssetImage('assets/profiles/user.png'),
                      ),
                      // spacing between avatar and text
                    ],
                  ),
                ],
              ),
              Config.spaceMedium,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const Text(
                    '01:14am Manila Time', //hour, Manila Time
                    style: TextStyle(fontSize: 16),
                  ),
                  const Text(
                    'Wed - Dec 02, 2026', //date
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),

              Config.spaceSmall,

              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 55,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: BoxBorder.all(color: Color(0xFFD6D3D1)),
                      ),
                      child: Row(
                        children: [
                          // Left: loop (search) icon
                          const Icon(
                            Icons.search,
                            size: 25,
                            color: Colors.black,
                          ),

                          const SizedBox(width: 8),

                          // Middle: text field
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

                          // Right: filter icon
                          IconButton(
                            icon: const Icon(
                              Icons.tune,
                              size: 20,
                              color: Colors.black,
                            ),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () {
                              // open filter options
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              //Config.spaceSmall,
              // 👇 advert slider added here
              const SizedBox(height: 12),
              const AdvertSlider(),
              const SizedBox(height: 24),
              Config.spaceSmall,
              //module listing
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
                            FaIcon(module[index]['icon'], color: Colors.white),
                            const SizedBox(width: 20),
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
              Config.spaceSmall,
              Text(
                'Posts',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Config.spaceSmall,
              //Display created routes here
              RouteCard(
                departure: 'Manila',
                arrival: 'Yaounde',
                collectBy: 'Dec 08, 2026',
                arrivalDate: 'Dec 10, 2026',
                kilograms: 46,
                pricePerKg: 750,
                username: 'User Name',
                avatarAsset: 'assets/profiles/user.png',
                onShare: () {
                  // e.g. Share.share('Check this route: Manila → Cebu');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
