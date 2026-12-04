import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

enum _PostCategory { general, scamAlert, exchangeRate }

class _Post {
  const _Post({
    required this.author,
    required this.time,
    required this.content,
    required this.category,
    this.avatarAsset = '',
    this.likes = 0,
    this.comments = 0,
  });

  final String author;
  final String time;
  final String content;
  final _PostCategory category;
  final String avatarAsset;
  final int likes;
  final int comments;
}

class _CommunityPageState extends State<CommunityPage> {
  int _selectedCategory =
      0; // 0 = All, 1 = General, 2 = Scam Alert, 3 = Exchange Rate

  final List<_Post> _posts = const [
    _Post(
      author: 'Jean Bosco',
      time: '10 min ago',
      content:
          'Heads up: a "courier" is asking for upfront payment via mobile money '
          'before pickup. Do not pay before you see the parcel. Report any '
          'similar messages.',
      category: _PostCategory.scamAlert,
      avatarAsset: 'assets/profiles/user.png',
      likes: 12,
      comments: 4,
    ),
    _Post(
      author: 'Marie Claire',
      time: '32 min ago',
      content:
          'USD → XAF is around 610 this morning at the central market. '
          'Better than yesterday.',
      category: _PostCategory.exchangeRate,
      likes: 8,
      comments: 2,
    ),
    _Post(
      author: 'Paul Nkeng',
      time: '1 h ago',
      content:
          'Anyone travelling Douala → Yaounde tomorrow morning? I have a small '
          'parcel (3 kg) and would like to share the trip.',
      category: _PostCategory.general,
      likes: 5,
      comments: 7,
    ),
    _Post(
      author: 'Alice Mbah',
      time: '3 h ago',
      content:
          'Reminder: always confirm the sender\'s phone number before handing '
          'over a parcel. Stay safe out there.',
      category: _PostCategory.general,
      likes: 21,
      comments: 9,
    ),
    _Post(
      author: 'Ubavaro Team',
      time: 'Yesterday',
      content:
          'New feature: you can now see exchange rates directly in the app. '
          'Check the Exchange Rate category for daily updates.',
      category: _PostCategory.exchangeRate,
      likes: 34,
      comments: 11,
    ),
  ];

  List<_Post> get _filteredPosts {
    if (_selectedCategory == 0) return _posts;
    final target = _categoryForIndex(_selectedCategory);
    return _posts.where((p) => p.category == target).toList();
  }

  _PostCategory _categoryForIndex(int index) {
    switch (index) {
      case 1:
        return _PostCategory.general;
      case 2:
        return _PostCategory.scamAlert;
      case 3:
      default:
        return _PostCategory.exchangeRate;
    }
  }

  String _categoryLabel(int index) {
    switch (index) {
      case 1:
        return 'General';
      case 2:
        return 'Scam Alert';
      case 3:
        return 'Exchange Rate';
      default:
        return 'All';
    }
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
        automaticallyImplyLeading: false,
        title: const Text(
          'Community',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          // ── Category chips ─────────────────────────────────────────
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              // 👇 centers each chip vertically within the 36px height
              itemExtent: null,
              children: [
                _centeredChip(
                  _CategoryChip(
                    label: 'All',
                    selected: _selectedCategory == 0,
                    onTap: () => setState(() => _selectedCategory = 0),
                  ),
                ),
                const SizedBox(width: 8),
                _centeredChip(
                  _CategoryChip(
                    label: 'General',
                    selected: _selectedCategory == 1,
                    onTap: () => setState(() => _selectedCategory = 1),
                  ),
                ),
                const SizedBox(width: 8),
                _centeredChip(
                  _CategoryChip(
                    label: 'Scam Alert',
                    selected: _selectedCategory == 2,
                    onTap: () => setState(() => _selectedCategory = 2),
                  ),
                ),
                const SizedBox(width: 8),
                _centeredChip(
                  _CategoryChip(
                    label: 'Exchange Rate',
                    selected: _selectedCategory == 3,
                    onTap: () => setState(() => _selectedCategory = 3),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ── Post feed ──────────────────────────────────────────────
          Expanded(
            child: _filteredPosts.isEmpty
                ? Center(
                    child: Text(
                      'No ${_categoryLabel(_selectedCategory).toLowerCase()} posts',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(15, 4, 15, 16),
                    itemCount: _filteredPosts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _PostCard(post: _filteredPosts[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _centeredChip(Widget child) {
    return Center(
      child: child,
    ); // centers the chip vertically + horizontally in its slot
  }
}

// ── Category chip (same visual as Messages/Offers pages) ────────────────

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

// ── Post card ───────────────────────────────────────────────────────────

class _PostCard extends StatelessWidget {
  const _PostCard({required this.post});
  final _Post post;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: avatar + author + time + category badge
          Row(
            children: [
              _buildAvatar(),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.author,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      post.time,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              _CategoryBadge(category: post.category),
            ],
          ),
          const SizedBox(height: 10),

          // Body
          Text(
            post.content,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 12),

          // Footer: likes + comments
          Row(
            children: [
              _ActionChip(
                icon: Icons.favorite_border,
                label: '${post.likes}',
                onTap: () {
                  // TODO: like
                },
              ),
              const SizedBox(width: 16),
              _ActionChip(
                icon: Icons.mode_comment_outlined,
                label: '${post.comments}',
                onTap: () {
                  // TODO: open comments
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    if (post.avatarAsset.isNotEmpty) {
      return CircleAvatar(
        radius: 18,
        backgroundImage: AssetImage(post.avatarAsset),
        onBackgroundImageError: (_, __) {},
      );
    }
    return CircleAvatar(
      radius: 18,
      backgroundColor: Config.primaryColor.withOpacity(0.15),
      child: Text(
        post.author[0].toUpperCase(),
        style: TextStyle(
          color: Config.primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}

// ── Category badge on each post ─────────────────────────────────────────

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.category});
  final _PostCategory category;

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color color;
    switch (category) {
      case _PostCategory.general:
        label = 'General';
        color = Colors.blue.shade700;
        break;
      case _PostCategory.scamAlert:
        label = 'Scam Alert';
        color = Colors.red.shade700;
        break;
      case _PostCategory.exchangeRate:
        label = 'Exchange Rate';
        color = Colors.green.shade700;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ── Footer action chip (like / comment) ─────────────────────────────────

class _ActionChip extends StatelessWidget {
  const _ActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: Colors.grey.shade600),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
