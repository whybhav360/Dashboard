import 'package:flutter/material.dart';
import '../responsive/responsive_layout.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveLayout.isMobile(context);

    return Row(
      children: [
        if (!isMobile)
          const Text(
            "Home",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        if (!isMobile) const SizedBox(width: 20),
        Expanded(
          child: Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E263C),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const TextField(
              style: TextStyle(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
                suffixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.description, color: Colors.grey, size: 20),
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.all(8),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications, color: Colors.orange, size: 20),
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.all(8),
        ),
        if (!isMobile)
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.power_settings_new, color: Colors.grey, size: 20),
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(8),
          ),
        const SizedBox(width: 8),
        CircleAvatar(
          radius: 16,
          backgroundColor: Colors.grey[300],
          child: ClipOval(
            child: Image.network(
              'https://picsum.photos/id/64/50/50',
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}
