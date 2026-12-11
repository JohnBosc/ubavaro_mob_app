import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class OrderOnlinePage extends StatefulWidget {
  const OrderOnlinePage({super.key});

  @override
  State<OrderOnlinePage> createState() => _OrderOnlinePageState();
}

class _OnlinePlatform {
  const _OnlinePlatform({
    required this.name,
    required this.iconPath,
    required this.url,
  });

  final String name;
  final String iconPath;
  final String url;
}

// ── City suggestion model ───────────────────────────────────────────────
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
  CityOption('Quezon City', 'Philippines'),
  CityOption('Yaounde', 'Cameroon'),
  CityOption('Douala', 'Cameroon'),
  CityOption('Kribi', 'Cameroon'),
  CityOption('Bafoussam', 'Cameroon'),
  CityOption('Paris', 'France'),
  CityOption('London', 'UK'),
  CityOption('Guangzhou', 'China'),
];

class _OrderOnlinePageState extends State<OrderOnlinePage> {
  final TextEditingController _searchController = TextEditingController();

  // ── Article form state ──────────────────────────────────────────
  final List<TextEditingController> _linkControllers = [
    TextEditingController(),
  ];
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();

  // Persistent focus nodes — needed for instant city suggestions.
  final FocusNode _cityFocus = FocusNode();

  CityOption? _selectedCity;

  String _selectedCountryCode = '+63'; // Philippines default
  static const List<String> _countryCodes = [
    '+63', // Philippines
    '+237', // Cameroon
    '+33', // France
    '+1', // USA / Canada
    '+44', // UK
    '+86', // China
  ];

  final List<_OnlinePlatform> _platforms = const [
    _OnlinePlatform(
      name: 'Lazada Philippines',
      iconPath: 'assets/platforms/lazada.png',
      url: 'https://www.lazada.com.ph',
    ),
    _OnlinePlatform(
      name: 'Shopee',
      iconPath: 'assets/platforms/shopee.png',
      url: 'https://shopee.ph',
    ),
    _OnlinePlatform(
      name: 'Temu Philippines',
      iconPath: 'assets/platforms/temu.png',
      url: 'https://www.temu.com/ph',
    ),
    _OnlinePlatform(
      name: 'SHEIN Philippines',
      iconPath: 'assets/platforms/shein.png',
      url: 'https://ph.shein.com',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    for (final c in _linkControllers) {
      c.dispose();
    }
    _cityController.dispose();
    _cityFocus.dispose();
    _phoneController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  List<_OnlinePlatform> get _filteredPlatforms {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return _platforms;
    return _platforms
        .where((p) => p.name.toLowerCase().contains(query))
        .toList();
  }

  // ── Open the platform in the device browser / app ───────────────
  Future<void> _openPlatform(_OnlinePlatform platform) async {
    final uri = Uri.tryParse(platform.url);
    if (uri == null) {
      _showSnack('Invalid URL for ${platform.name}');
      return;
    }
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication, // 👈 hands off to the OS
      );
      if (!launched) {
        _showSnack('Could not open ${platform.name}');
      }
    } catch (e) {
      debugPrint('launchUrl error: $e');
      _showSnack('Could not open ${platform.name}');
    }
  }

  void _addLinkField() {
    setState(() => _linkControllers.add(TextEditingController()));
  }

  void _removeLinkField(int index) {
    if (_linkControllers.length <= 1) return;
    setState(() {
      _linkControllers[index].dispose();
      _linkControllers.removeAt(index);
    });
  }

  void _submitOrder() {
    final links = _linkControllers
        .map((c) => c.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    final city = _cityController.text.trim();
    final phone = _phoneController.text.trim();
    final details = _detailsController.text.trim();

    if (links.isEmpty) {
      _showSnack('Please paste at least one article link.');
      return;
    }
    if (city.isEmpty) {
      _showSnack('Please enter the destination city.');
      return;
    }
    if (phone.isEmpty) {
      _showSnack('Please enter your WhatsApp number.');
      return;
    }

    final payload = {
      'links': links,
      'destinationCity': city,
      'destinationCountry': _selectedCity?.country,
      'whatsapp': '$_selectedCountryCode $phone',
      'details': details,
    };
    debugPrint('Order submitted: $payload');
    _showSnack('Order submitted! We will contact you on WhatsApp.');
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    Config().init(context);

    final filtered = _filteredPlatforms;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Order Online',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          // ── Fixed search bar ────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 4, 15, 10),
            child: Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, size: 22, color: Colors.grey.shade600),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        hintText: 'Search online platform',
                        border: InputBorder.none,
                        isDense: true,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        setState(() {});
                      },
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: Colors.grey.shade600,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const Divider(height: 1, thickness: 0.5),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(15, 12, 15, 24),
              children: [
                const Text(
                  'Shop from',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),

                if (filtered.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'No platform matches "${_searchController.text}"',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  )
                else
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 2.6,
                    children: filtered
                        .map(
                          (p) => _PlatformTile(
                            platform: p,
                            onTap: () => _openPlatform(p),
                          ),
                        )
                        .toList(),
                  ),

                const SizedBox(height: 24),
                const Divider(height: 1, thickness: 0.5),
                const SizedBox(height: 16),

                const Text(
                  'Order from an article link',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),

                ...List.generate(_linkControllers.length, (i) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: _FormField(
                            label: 'Article link ${i + 1}',
                            hint: 'https://...',
                            controller: _linkControllers[i],
                            keyboardType: TextInputType.url,
                          ),
                        ),
                        if (_linkControllers.length > 1)
                          IconButton(
                            onPressed: () => _removeLinkField(i),
                            icon: Icon(
                              Icons.remove_circle_outline,
                              color: Colors.red.shade400,
                            ),
                            tooltip: 'Remove link',
                          ),
                      ],
                    ),
                  );
                }),

                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: _addLinkField,
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add another article link'),
                  ),
                ),
                const SizedBox(height: 8),

                // ── Destination city with autocomplete ───────────
                _cityAutocompleteField(),
                const SizedBox(height: 10),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedCountryCode,
                          items: _countryCodes
                              .map(
                                (c) =>
                                    DropdownMenuItem(value: c, child: Text(c)),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) {
                              setState(() => _selectedCountryCode = v);
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _FormField(
                        label: 'WhatsApp number',
                        hint: '812 345 6789',
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                _FormField(
                  label: 'Additional details',
                  hint: 'Size, color, quantity, notes…',
                  controller: _detailsController,
                  maxLines: 3,
                ),
                const SizedBox(height: 20),

                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _submitOrder,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Config.primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Submit order',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Builder(
        builder: (context) {
          final bottomInset = MediaQuery.paddingOf(context).bottom;
          return SizedBox(
            height: bottomInset,
            child: const ColoredBox(color: Colors.transparent),
          );
        },
      ),
    );
  }

  // ── Destination city autocomplete ───────────────────────────────
  Widget _cityAutocompleteField() {
    return RawAutocomplete<CityOption>(
      textEditingController: _cityController,
      focusNode: _cityFocus,
      optionsBuilder: (TextEditingValue value) {
        final q = value.text.trim().toLowerCase();
        if (q.isEmpty) return const Iterable<CityOption>.empty();
        return kCities.where(
          (c) =>
              c.city.toLowerCase().contains(q) ||
              c.country.toLowerCase().contains(q) ||
              c.label.toLowerCase().contains(q),
        );
      },
      displayStringForOption: (c) => c.label,
      onSelected: (c) {
        setState(() => _selectedCity = c);
        _cityController.text = c.label;
      },
      fieldViewBuilder: (context, textController, node, onFieldSubmitted) {
        return TextFormField(
          controller: textController,
          focusNode: node,
          onChanged: (_) => setState(() {
            // If the user edits the text away from the chosen city,
            // clear the stored selection so the payload stays accurate.
            if (_selectedCity != null &&
                textController.text != _selectedCity!.label) {
              _selectedCity = null;
            }
          }),
          decoration: InputDecoration(
            labelText: 'Destination city',
            hintText: 'Start typing a city…',
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Config.primaryColor),
            ),
            suffixIcon: textController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () {
                      textController.clear();
                      setState(() => _selectedCity = null);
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
    );
  }
}

// ── Platform tile ───────────────────────────────────────────────────────

class _PlatformTile extends StatelessWidget {
  const _PlatformTile({required this.platform, required this.onTap});

  final _OnlinePlatform platform;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Material(
        color: Colors.grey.shade100,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                SizedBox(
                  width: 32,
                  height: 32,
                  child: Image.asset(
                    platform.iconPath,
                    fit: BoxFit.contain,
                    errorBuilder: (_, e, __) {
                      debugPrint('Platform icon error: $e');
                      return Icon(
                        Icons.shopping_bag_outlined,
                        color: Colors.grey.shade500,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    platform.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Labeled text field ──────────────────────────────────────────────────

class _FormField extends StatelessWidget {
  const _FormField({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.maxLines = 1,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Config.primaryColor),
        ),
      ),
    );
  }
}
