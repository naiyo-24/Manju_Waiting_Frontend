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
    this.height = 54,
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
    final scale = (MediaQuery.sizeOf(context).width / 960).clamp(0.95, 1.8);
    // Duplicate items to create a seamless continuous loop.
    final repeatedItems = [...widget.items, ...widget.items, ...widget.items];

    return Container(
      height: widget.height * scale,
      width: double.infinity,
      color: widget.backgroundColor,
      padding: EdgeInsets.symmetric(vertical: 6 * scale),
      child: ListView.separated(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 12 * scale),
        itemCount: repeatedItems.length,
        separatorBuilder: (_, _) => SizedBox(width: 12 * scale),
        itemBuilder: (context, index) {
          final item = repeatedItems[index];
          return Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16 * scale,
              vertical: 6 * scale,
            ),
            decoration: BoxDecoration(
              color: widget.pillColor,
              borderRadius: BorderRadius.circular(8 * scale),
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
                Icon(item.icon, color: Colors.white, size: 18 * scale),
                SizedBox(width: 8 * scale),
                Text(
                  item.label,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14 * scale,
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
