import 'dart:async';
import 'package:flutter/material.dart';

/// Item model for [MarqueeTickerBar].
class TickerItem {
  final String label;
  final IconData icon;

  const TickerItem({required this.label, required this.icon});
}

/// Smooth auto-scrolling horizontal ticker bar for categories or lab tests.
class MarqueeTickerBar extends StatefulWidget {
  final List<TickerItem> items;
  final Color pillColor;
  final Color backgroundColor;
  final double height;

  const MarqueeTickerBar({
    super.key,
    required this.items,
    required this.pillColor,
    this.backgroundColor = Colors.white,
    this.height = 46,
  });

  @override
  State<MarqueeTickerBar> createState() => _MarqueeTickerBarState();
}

class _MarqueeTickerBarState extends State<MarqueeTickerBar> {
  late final ScrollController _scrollController;
  Timer? _scrollTimer;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startAutoScroll());
  }

  void _startAutoScroll() {
    _scrollTimer = Timer.periodic(const Duration(milliseconds: 40), (_) {
      if (!mounted || !_scrollController.hasClients) return;
      final maxExtent = _scrollController.position.maxScrollExtent;
      if (maxExtent <= 0) return;

      final nextOffset = _scrollController.offset + 1.0;
      if (nextOffset >= maxExtent) {
        _scrollController.jumpTo(0);
      } else {
        _scrollController.jumpTo(nextOffset);
      }
    });
  }

  @override
  void dispose() {
    _scrollTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Duplicate items to create a seamless continuous loop.
    final repeatedItems = [...widget.items, ...widget.items, ...widget.items];

    return Container(
      height: widget.height,
      width: double.infinity,
      color: widget.backgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ListView.separated(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: repeatedItems.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final item = repeatedItems[index];
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: widget.pillColor,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(item.icon, color: Colors.white, size: 15),
                const SizedBox(width: 6),
                Text(
                  item.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
