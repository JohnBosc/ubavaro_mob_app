import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ubavaro_mob_app/components/route_card.dart';
import 'package:ubavaro_mob_app/utils/config.dart';
import 'package:ubavaro_mob_app/components/advert_slider.dart';
import 'package:ubavaro_mob_app/screens/my_parcels_page.dart';
import 'package:ubavaro_mob_app/screens/my_routes_page.dart';
import 'package:ubavaro_mob_app/screens/order_online_page.dart';
import 'package:ubavaro_mob_app/screens/digital_id_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// ── City model used by the filter ───────────────────────────────────────
class CityOption {
  const CityOption(this.city, this.country);
  final String city;
  final String country;

  String get label => '$city, $country';
}

const List<CityOption> kCities = [
  CityOption('Manila', 'Philippines'),
  CityOption('Cebu', 'Philippines'),
  CityOption('Davao', 'Philippines'),
  CityOption('Yaounde', 'Cameroon'),
  CityOption('Douala', 'Cameroon'),
  CityOption('Kribi', 'Cameroon'),
  CityOption('Bafoussam', 'Cameroon'),
  CityOption('Paris', 'France'),
  CityOption('London', 'UK'),
  CityOption('Guangzhou', 'China'),
];

// ── Route model (used for the searchable feed) ──────────────────────────
class RouteItem {
  const RouteItem({
    required this.departure,
    required this.arrival,
    required this.collectBy,
    required this.arrivalDate,
    required this.kilograms,
    required this.pricePerKg,
    required this.username,
    this.avatarAsset = 'assets/profiles/user.png',
  });

  final String departure;
  final String arrival;
  final String collectBy;
  final DateTime arrivalDate;
  final double kilograms;
  final double pricePerKg;
  final String username;
  final String avatarAsset;
}

// ── Search filter value ─────────────────────────────────────────────────
class RouteFilter {
  const RouteFilter({this.from, this.to, this.arrivalDate});
  final CityOption? from;
  final CityOption? to;
  final DateTime? arrivalDate;

  bool get isEmpty => from == null && to == null && arrivalDate == null;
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
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      alignment: Alignment.center,
      child: child,
    );
  }

  @override
  bool shouldRebuild(_SearchBarDelegate oldDelegate) =>
      oldDelegate.child != child || oldDelegate.height != height;
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> module = [
    {
      "icon": FontAwesomeIcons.box,
      "module": "My Parcels",
      "image": "assets/modules/parcels.png",
    },
    {
      "icon": FontAwesomeIcons.planeUp,
      "module": "My Routes",
      "image": "assets/modules/routes.jpg",
    },
    {
      "icon": FontAwesomeIcons.cartShopping,
      "module": "Order Online",
      "image": "assets/modules/orders.jpg",
    },
    {
      "icon": FontAwesomeIcons.idCard,
      "module": "Digital ID",
      "image": "assets/modules/id.jpg",
    },
  ];

  // ── All routes available on the feed ─────────────────────────────
  final List<RouteItem> _allRoutes = [
    RouteItem(
      departure: 'Manila',
      arrival: 'Yaounde',
      collectBy: 'Dec 08, 2026',
      arrivalDate: DateTime(2026, 12, 10),
      kilograms: 46,
      pricePerKg: 750,
      username: 'User 1',
    ),
    RouteItem(
      departure: 'Douala',
      arrival: 'Manila',
      collectBy: 'Dec 18, 2026',
      arrivalDate: DateTime(2026, 12, 20),
      kilograms: 23,
      pricePerKg: 850,
      username: 'User 2',
    ),
    RouteItem(
      departure: 'Yaounde',
      arrival: 'Kribi',
      collectBy: 'Dec 15, 2026',
      arrivalDate: DateTime(2026, 12, 17),
      kilograms: 12,
      pricePerKg: 900,
      username: 'User 3',
    ),
  ];

  // ── Active filter (null = no search yet) ─────────────────────────
  RouteFilter? _activeFilter;

  List<RouteItem> get _visibleRoutes {
    // Auto-hide routes older than 5 days after arrival date
    final now = DateTime.now();
    final live = _allRoutes
        .where((r) => now.difference(r.arrivalDate).inDays <= 5)
        .toList();

    final f = _activeFilter;
    if (f == null || f.isEmpty) return live;

    return live.where((r) {
      final matchesFrom =
          f.from == null ||
          r.departure.toLowerCase() == f.from!.city.toLowerCase();
      final matchesTo =
          f.to == null || r.arrival.toLowerCase() == f.to!.city.toLowerCase();
      final matchesDate =
          f.arrivalDate == null || _isSameDay(r.arrivalDate, f.arrivalDate!);
      return matchesFrom && matchesTo && matchesDate;
    }).toList();
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Future<void> _openFilterSheet() async {
    final result = await showModalBottomSheet<RouteFilter>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _RouteFilterSheet(initial: _activeFilter),
    );
    if (result != null) {
      setState(() => _activeFilter = result.isEmpty ? null : result);
    }
  }

  @override
  Widget build(BuildContext context) {
    Config().init(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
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

            // ── Pinned search bar ────────────────────────────────
            SliverPersistentHeader(
              pinned: true,
              delegate: _SearchBarDelegate(
                height: 55,
                child: _buildSearchBar(context),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: 12),
                  const AdvertSlider(),
                  const SizedBox(height: 24),
                  Config.spaceSmall(context),

                  // Module strip
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const spacing = 10.0;
                      final maxButtonHeight = constraints.maxWidth * 0.143;
                      return SizedBox(
                        height: maxButtonHeight,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: module.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: spacing),
                          itemBuilder: (context, index) {
                            final item = module[index];
                            final String? imagePath = item['image'] as String?;
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Material(
                                color: const Color(0xFF00695C),
                                child: InkWell(
                                  onTap: () => _onModuleTap(index),
                                  child:
                                      imagePath != null && imagePath.isNotEmpty
                                      ? ConstrainedBox(
                                          constraints: BoxConstraints(
                                            maxHeight: maxButtonHeight,
                                          ),
                                          child: Image.asset(
                                            imagePath,
                                            fit: BoxFit.contain,
                                            errorBuilder: (_, e, __) {
                                              debugPrint(
                                                'Module image error '
                                                '($imagePath): $e',
                                              );
                                              return _fallbackTile();
                                            },
                                          ),
                                        )
                                      : _fallbackTile(),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  Config.spaceSmall(context),

                  // ── Active filter chip + clear ─────────────────
                  if (_activeFilter != null && !_activeFilter!.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _activeFilterChip(),
                    ),

                  // ── Results header ─────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _activeFilter == null || _activeFilter!.isEmpty
                            ? 'Posts'
                            : 'Results (${_visibleRoutes.length})',
                        style: const TextStyle(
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

                  // ── Results or empty state ─────────────────────
                  if (_visibleRoutes.isEmpty)
                    _noResults()
                  else
                    ..._visibleRoutes.map(
                      (r) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: RouteCard(
                          departure: r.departure,
                          arrival: r.arrival,
                          collectBy: r.collectBy,
                          arrivalDate: _formatDate(r.arrivalDate),
                          kilograms: r.kilograms,
                          pricePerKg: r.pricePerKg,
                          username: r.username,
                          avatarAsset: r.avatarAsset,
                          onShare: () {},
                        ),
                      ),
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

  // ── Active filter summary chip ──────────────────────────────────
  Widget _activeFilterChip() {
    final f = _activeFilter!;
    final parts = <String>[
      if (f.from != null) 'From: ${f.from!.label}',
      if (f.to != null) 'To: ${f.to!.label}',
      if (f.arrivalDate != null) 'Arrival: ${_formatDate(f.arrivalDate!)}',
    ];
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Config.primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Config.primaryColor.withOpacity(0.25)),
            ),
            child: Text(
              parts.join('  ·  '),
              style: TextStyle(fontSize: 12, color: Config.primaryColor),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        IconButton(
          onPressed: () => setState(() => _activeFilter = null),
          tooltip: 'Clear filter',
          icon: const Icon(Icons.close, size: 18),
        ),
      ],
    );
  }

  // ── No results + create-alert suggestion ────────────────────────
  Widget _noResults() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Icon(Icons.search_off, size: 48, color: Colors.grey.shade400),
          const SizedBox(height: 8),
          Text(
            'No routes found for this search',
            style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
          ),
          const SizedBox(height: 6),
          Text(
            'Create an alert and we will notify you when a matching route is posted.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ElevatedButton.icon(
              onPressed: _createAlert,
              icon: const Icon(Icons.notifications_active_outlined, size: 18),
              label: const Text('Create alert'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Config.primaryColor,
                foregroundColor: Colors.white,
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

  void _createAlert() {
    // Save the current filter as an alert on the backend.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Alert created for this search')),
      );
  }

  String _formatDate(DateTime d) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[d.month - 1]} '
        '${d.day.toString().padLeft(2, '0')}, ${d.year}';
  }

  // ── Search bar (tap = open filter sheet) ───────────────────────
  Widget _buildSearchBar(BuildContext context) {
    final hasFilter = _activeFilter != null && !_activeFilter!.isEmpty;
    return GestureDetector(
      onTap: _openFilterSheet,
      child: AbsorbPointer(
        // Prevent the TextField from focusing; the whole bar opens the sheet.
        child: Container(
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
                child: Text(
                  hasFilter ? 'Filter active — tap to refine' : 'Search Routes',
                  style: TextStyle(
                    fontSize: 15,
                    color: hasFilter ? Colors.black87 : Colors.grey.shade600,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.tune, size: 20, color: Colors.black),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: _openFilterSheet,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onModuleTap(int index) {
    switch (module[index]['module']) {
      case 'My Parcels':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MyParcelsPage()),
        );
        break;
      case 'My Routes':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MyRoutesPage()),
        );
        break;
      case 'Order Online':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const OrderOnlinePage()),
        );
        break;
      case 'Digital ID':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DigitalIdPage()),
        );
        break;
    }
  }
}

// ── Fallback tile ───────────────────────────────────────────────────────
Widget _fallbackTile() {
  return Container(
    color: const Color(0xFF00695C),
    alignment: Alignment.center,
    child: const Icon(
      Icons.image_not_supported_outlined,
      color: Colors.white54,
    ),
  );
}

// ── Filter bottom sheet ─────────────────────────────────────────────────
class _RouteFilterSheet extends StatefulWidget {
  const _RouteFilterSheet({this.initial});
  final RouteFilter? initial;

  @override
  State<_RouteFilterSheet> createState() => _RouteFilterSheetState();
}

class _RouteFilterSheetState extends State<_RouteFilterSheet> {
  CityOption? _from;
  CityOption? _to;
  DateTime? _arrivalDate;

  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();

  // 👇 Persistent focus nodes — critical for instant autocomplete.
  final FocusNode _fromFocus = FocusNode();
  final FocusNode _toFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    if (i != null) {
      _from = i.from;
      _to = i.to;
      _arrivalDate = i.arrivalDate;
      if (_from != null) _fromController.text = _from!.label;
      if (_to != null) _toController.text = _to!.label;
    }
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _fromFocus.dispose();
    _toFocus.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _arrivalDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      helpText: 'Arrival date',
    );
    if (picked != null) setState(() => _arrivalDate = picked);
  }

  String _formatDate(DateTime d) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[d.month - 1]} '
        '${d.day.toString().padLeft(2, '0')}, ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter routes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // ── From (city + country) ─────────────────────────
              _cityField(
                label: 'From (departure city)',
                controller: _fromController,
                focusNode: _fromFocus,
                onSelected: (c) {
                  setState(() {
                    _from = c;
                    _fromController.text = c.label;
                  });
                },
                onClear: () {
                  setState(() {
                    _from = null;
                    _fromController.clear();
                  });
                },
              ),
              const SizedBox(height: 12),

              // ── To (city + country) ───────────────────────────
              _cityField(
                label: 'To (arrival city)',
                controller: _toController,
                focusNode: _toFocus,
                onSelected: (c) {
                  setState(() {
                    _to = c;
                    _toController.text = c.label;
                  });
                },
                onClear: () {
                  setState(() {
                    _to = null;
                    _toController.clear();
                  });
                },
              ),
              const SizedBox(height: 12),

              // ── Arrival date ──────────────────────────────────
              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(8),
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Arrival date',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    suffixIcon: const Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                    ),
                  ),
                  child: Text(
                    _arrivalDate != null
                        ? _formatDate(_arrivalDate!)
                        : 'Select a date',
                    style: TextStyle(
                      fontSize: 14,
                      color: _arrivalDate != null
                          ? Colors.black87
                          : Colors.grey.shade600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ── Actions ───────────────────────────────────────
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _from = null;
                        _to = null;
                        _arrivalDate = null;
                        _fromController.clear();
                        _toController.clear();
                        setState(() {});
                      },
                      child: const Text('Clear'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          RouteFilter(
                            from: _from,
                            to: _to,
                            arrivalDate: _arrivalDate,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Config.primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        minimumSize: const Size.fromHeight(46),
                      ),
                      child: const Text(
                        'Search',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── City autocomplete field ───────────────────────────────────────
  Widget _cityField({
    required String label,
    required TextEditingController controller,
    required FocusNode focusNode,
    required ValueChanged<CityOption> onSelected,
    required VoidCallback onClear,
  }) {
    return RawAutocomplete<CityOption>(
      textEditingController: controller,
      focusNode: focusNode,
      optionsBuilder: (TextEditingValue value) {
        final q = value.text.trim().toLowerCase();
        if (q.isEmpty) return const Iterable<CityOption>.empty();

        // Match city, country, or the full "City, Country" label so
        // suggestions appear on the very first keystroke.
        return kCities.where(
          (c) =>
              c.city.toLowerCase().contains(q) ||
              c.country.toLowerCase().contains(q) ||
              c.label.toLowerCase().contains(q),
        );
      },
      displayStringForOption: (c) => c.label,
      fieldViewBuilder: (context, textController, node, onFieldSubmitted) {
        return TextFormField(
          controller: textController,
          focusNode: node,
          // Rebuild on each keystroke so the clear (✕) button updates
          // immediately and the overlay stays in sync with the text.
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: label,
            hintText: 'Start typing a city…',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            suffixIcon: textController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () {
                      textController.clear();
                      onClear();
                    },
                  )
                : null,
          ),
          onFieldSubmitted: (_) => onFieldSubmitted(),
        );
      },
      optionsViewBuilder: (context, onSelected, options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 220, maxWidth: 360),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (context, i) {
                  final c = options.elementAt(i);
                  return ListTile(
                    dense: true,
                    title: Text(c.city),
                    subtitle: Text(
                      c.country,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    onTap: () => onSelected(c),
                  );
                },
              ),
            ),
          ),
        );
      },
      onSelected: onSelected,
    );
  }
}
