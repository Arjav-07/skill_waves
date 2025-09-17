import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NavBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onItemTapped;

  const NavBar({
    Key? key,
    required this.currentIndex,
    required this.onItemTapped,
  }) : super(key: key);

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> with TickerProviderStateMixin {
  late AnimationController _switchController;
  int _hoveredIndex = -1;
  int _previousIndex = 0;

  final navItems = [
    {'icon': Icons.home_rounded, 'label': 'Home'},
    {'icon': Icons.work_outline_rounded, 'label': 'Internships'},
    {'icon': Icons.psychology_rounded, 'label': 'Skills'},
    {'icon': Icons.chat_bubble_outline_rounded, 'label': 'Chat'},
    {'icon': Icons.person_outline_rounded, 'label': 'Profile'},
  ];

  @override
  void initState() {
    super.initState();
    _switchController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _previousIndex = widget.currentIndex;
  }

  @override
  void didUpdateWidget(NavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _previousIndex = oldWidget.currentIndex;
      _switchController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _switchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.all(16),
      height: 60,
      decoration: BoxDecoration(
        color: colorScheme.surface.withOpacity(0.95),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          // Layered shadow 1
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
          // Layered shadow 2
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            spreadRadius: 4,
            offset: const Offset(0, 10),
          ),
          // Layered shadow 3
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 30,
            spreadRadius: 8,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: navItems.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isActive = widget.currentIndex == index;
          final isHovered = _hoveredIndex == index;

          return MouseRegion(
            onEnter: (_) => setState(() => _hoveredIndex = index),
            onExit: (_) => setState(() => _hoveredIndex = -1),
            child: GestureDetector(
              onTap: () {
                widget.onItemTapped(index);
                HapticFeedback.lightImpact();
              },
              child: AnimatedBuilder(
                animation: _switchController,
                builder: (context, child) {
                  final bounceValue = _switchController.value < 0.5
                      ? Curves.easeOut.transform(_switchController.value * 2)
                      : Curves.easeIn.transform((_switchController.value - 0.5) * 2);

                  final shouldBounce = (index == widget.currentIndex && _switchController.isAnimating) ||
                      (index == _previousIndex && _switchController.isAnimating);

                  final bounceScale = shouldBounce ? 1.0 + (bounceValue * 0.2) : 1.0;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Transform.scale(
                          scale: bounceScale,
                          child: AnimatedScale(
                            scale: isActive || isHovered ? 1.1 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeOutBack,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOutCubic,
                              child: Icon(
                                item['icon'] as IconData,
                                size: 22,
                                color: isActive
                                    ? colorScheme.primary
                                    : isHovered
                                        ? colorScheme.primary.withOpacity(0.7)
                                        : colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeOutCubic,
                          height: 3,
                          width: isActive ? 20 : 0,
                          decoration: BoxDecoration(
                            color: colorScheme.primary,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
