import 'package:flutter/material.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Message page'));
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
