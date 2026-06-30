import 'package:flutter/material.dart';
import '../responsive/responsive_layout.dart';

class RightPanel extends StatelessWidget {
  const RightPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveLayout.isDesktop(context);

    Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          "GENERAL 10:00 AM TO 7:00 PM",
          style: TextStyle(color: Colors.white70, fontSize: 10),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        _buildCalendarPlaceholder(),
        const SizedBox(height: 16),
        _buildEventSection("Today Birthday", 2, Colors.purpleAccent),
        const SizedBox(height: 16),
        _buildEventSection("Anniversary", 3, Colors.yellowAccent),
      ],
    );

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E263C),
        borderRadius: BorderRadius.circular(isDesktop ? 0 : 20),
      ),
      padding: const EdgeInsets.all(16),
      child: isDesktop ? SingleChildScrollView(child: content) : content,
    );
  }

  Widget _buildCalendarPlaceholder() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("OCT 2023", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Icon(Icons.chevron_right, size: 20),
            ],
          ),
          const SizedBox(height: 8),
          const Text("Calendar Grid Placeholder", style: TextStyle(fontSize: 12)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildEventSection(String title, int count, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2D354E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.star, color: color, size: 14),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              const Spacer(),
              Icon(Icons.star, color: color, size: 14),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              3,
              (index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.grey[300],
                  child: ClipOval(
                    child: Image.network(
                      'https://picsum.photos/id/${10 + index}/50/50',
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 15),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Total", style: TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(width: 8),
              const Text("|", style: TextStyle(color: Colors.white70)),
              const SizedBox(width: 8),
              Text("$count", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.send, size: 14, color: Colors.white),
              label: Text("$title Wishing", style: const TextStyle(color: Colors.white, fontSize: 12)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5A55D2),
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
