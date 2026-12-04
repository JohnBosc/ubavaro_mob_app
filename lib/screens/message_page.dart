import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key, this.onBackToHome});

  /// Called when the user taps the back arrow — wire this to the
  /// MainLayout tab controller so it jumps back to the Home tab.
  final VoidCallback? onBackToHome;

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _Chat {
  const _Chat({
    required this.name,
    required this.lastMessage,
    required this.time,
    this.avatarAsset = '',
    this.unread = 0,
    this.isSupport = false,
  });

  final String name;
  final String lastMessage;
  final String time;
  final String avatarAsset;
  final int unread;
  final bool isSupport;
}

class _MessagePageState extends State<MessagePage> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedCategory = 0; // 0 = All, 1 = Unread

  final List<_Chat> _chats = const [
    _Chat(
      name: 'Ubavaro Support',
      lastMessage: 'Welcome to Ubavaro! How can we help you today?',
      time: 'now',
      isSupport: true,
    ),
    _Chat(
      name: 'Jean Bosco',
      lastMessage: 'See you tomorrow at the station.',
      time: '10:24 AM',
      avatarAsset: 'assets/profiles/user.png',
      unread: 2,
    ),
    _Chat(
      name: 'Marie Claire',
      lastMessage: 'Thanks for the update!',
      time: 'Yesterday',
    ),
    _Chat(
      name: 'Paul Nkeng',
      lastMessage: 'I got the parcel, thank you.',
      time: 'Yesterday',
      unread: 1,
    ),
    _Chat(
      name: 'Alice Mbah',
      lastMessage: 'Route booked for Monday.',
      time: 'Monday',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_Chat> get _filteredChats {
    final q = _searchController.text.trim().toLowerCase();
    final matches = _chats.where((c) {
      final matchesCategory = _selectedCategory == 0 || c.unread > 0;
      final matchesSearch =
          q.isEmpty ||
          c.name.toLowerCase().contains(q) ||
          c.lastMessage.toLowerCase().contains(q);
      return matchesCategory && matchesSearch;
    }).toList();

    // Pin support first, keep the rest in original order.
    final support = matches.where((c) => c.isSupport).toList();
    final others = matches.where((c) => !c.isSupport).toList();
    return [...support, ...others];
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
        automaticallyImplyLeading: false, // 👈 no default back arrow
        title: const Text(
          'Messages',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          // ── Search bar ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 12),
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
                        hintText: 'Search messages',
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

          // ── Category chips ─────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                _CategoryChip(
                  label: 'All',
                  selected: _selectedCategory == 0,
                  onTap: () => setState(() => _selectedCategory = 0),
                ),
                const SizedBox(width: 8),
                _CategoryChip(
                  label: 'Unread',
                  selected: _selectedCategory == 1,
                  onTap: () => setState(() => _selectedCategory = 1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ── Chat list ──────────────────────────────────────────────
          Expanded(
            child: _filteredChats.isEmpty
                ? Center(
                    child: Text(
                      _selectedCategory == 1
                          ? 'No unread messages'
                          : 'No messages found',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  )
                : ListView.separated(
                    itemCount: _filteredChats.length,
                    separatorBuilder: (_, __) => const Divider(
                      height: 1,
                      indent: 78,
                      endIndent: 15,
                      thickness: 0.5,
                    ),
                    itemBuilder: (context, index) {
                      return _ChatTile(chat: _filteredChats[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Category chip ───────────────────────────────────────────────────────

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Config.primaryColor : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

// ── Chat tile ───────────────────────────────────────────────────────────

class _ChatTile extends StatelessWidget {
  const _ChatTile({required this.chat});
  final _Chat chat;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
      leading: _buildAvatar(),
      title: Row(
        children: [
          Expanded(
            child: Text(
              chat.name,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            chat.time,
            style: TextStyle(
              fontSize: 12,
              color: chat.unread > 0
                  ? Config.primaryColor
                  : Colors.grey.shade600,
              fontWeight: chat.unread > 0 ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Row(
          children: [
            Expanded(
              child: Text(
                chat.lastMessage,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  color: chat.unread > 0
                      ? Colors.black87
                      : Colors.grey.shade600,
                  fontWeight: chat.unread > 0
                      ? FontWeight.w500
                      : FontWeight.normal,
                ),
              ),
            ),
            if (chat.unread > 0)
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                constraints: const BoxConstraints(minWidth: 18),
                decoration: BoxDecoration(
                  color: Config.primaryColor,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  chat.unread > 99 ? '99+' : '${chat.unread}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
      onTap: () {
        // TODO: open the chat thread for `chat.name`
      },
    );
  }

  Widget _buildAvatar() {
    // Ubavaro Support gets a branded icon avatar.
    if (chat.isSupport) {
      return CircleAvatar(
        radius: 24,
        backgroundColor: Config.primaryColor.withOpacity(0.15),
        child: Icon(Icons.support_agent, color: Config.primaryColor, size: 26),
      );
    }
    // Otherwise use the asset if provided…
    if (chat.avatarAsset.isNotEmpty) {
      return CircleAvatar(
        radius: 24,
        backgroundImage: AssetImage(chat.avatarAsset),
        onBackgroundImageError: (_, __) {}, // graceful if asset missing
      );
    }
    // …falling back to an initial avatar.
    return CircleAvatar(
      radius: 24,
      backgroundColor: Config.primaryColor.withOpacity(0.15),
      child: Text(
        chat.name[0].toUpperCase(),
        style: TextStyle(
          color: Config.primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }
}

// When a new message/offer arrives (e.g., from a stream, socket, or after fetching data), call:

// dart
// setState(() {
//   unreadMessages = newCount;
// });
// When the user opens Messages / Offers, clear the count:

// dart
// void _goTo(int page) {
//   setState(() {
//     currentPage = page;
//     if (page == _kMessages) unreadMessages = 0;
//     if (page == _kOffers) unseenOffers = 0;
//   });
//   _page.animateToPage(
//     page,
//     duration: const Duration(milliseconds: 500),
//     curve: Curves.easeInOut,
//   );
// }
