import 'package:flutter/material.dart';

class OfferPage extends StatefulWidget {
  const OfferPage({super.key});

  @override
  State<OfferPage> createState() => _OfferPageState();
}

class _OfferPageState extends State<OfferPage> {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Offer page'));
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