import 'dart:async';
import 'package:flutter/material.dart';

class AdvertSlider extends StatefulWidget {
  const AdvertSlider({super.key});

  @override
  State<AdvertSlider> createState() => _AdvertSliderState();
}

class _AdvertSliderState extends State<AdvertSlider> {
  final List<String> advertImages = [
    'assets/sliders/advert1.jpg',
    'assets/sliders/advert2.jpg',
    'assets/sliders/advert3.jpg',
    'assets/sliders/advert4.jpg',
    //add next image to add more slide
  ];

  final PageController _pageController = PageController();
  Timer? _autoPlayTimer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _autoPlayTimer?.cancel();
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_pageController.hasClients) return;
      final next = (_currentPage + 1) % advertImages.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void _onAdvertTap(int index) {
    debugPrint('Advert $index tapped');
    // Navigator.push(...) or launchUrl(...)
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 150, // 👈 adjust to your desired banner height
          child: PageView.builder(
            controller: _pageController,
            itemCount: advertImages.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
              _startAutoPlay(); // reset timer so manual swipe doesn't double-advance
            },
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => _onAdvertTap(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      color: Colors
                          .transparent, // 👈 neutral backdrop for the empty space
                      child: Image.asset(
                        advertImages[index],
                        fit: BoxFit
                            .contain, // 👈 whole image visible, centered, no crop
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (_, e, __) {
                          debugPrint('Advert image error: $e');
                          return const Center(
                            child: Icon(Icons.broken_image, size: 32),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        // 👇 dot indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(advertImages.length, (i) {
            final active = i == _currentPage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: active ? 18 : 6,
              decoration: BoxDecoration(
                color: active ? Colors.black : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}
