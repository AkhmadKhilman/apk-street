import 'package:flutter/material.dart';

/// Kartu yang bisa diketuk
class DashboardCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const DashboardCard({super.key, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias, // efek ketuk mengikuti sudut kartu
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    );
  }
}

/// Ikon dengan latar bulat berwarna lembut
class IconBubble extends StatelessWidget {
  final IconData icon;
  final Color color;

  const IconBubble({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: color.withAlpha(30),
      child: Icon(icon, color: color),
    );
  }
}
