import 'package:flutter/material.dart';

class TopCreators extends StatelessWidget {
  const TopCreators({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E263C),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Top Creators",
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(flex: 2, child: Text("Name", style: TextStyle(color: Colors.grey, fontSize: 12))),
              Expanded(child: Text("Artworks", style: TextStyle(color: Colors.grey, fontSize: 12))),
              Expanded(child: Text("Rating", style: TextStyle(color: Colors.grey, fontSize: 12))),
            ],
          ),
          const Divider(color: Colors.grey),
          _buildCreatorRow("@maddison_c21", "9821"),
          _buildCreatorRow("@karl.wil02", "7032"),
          _buildCreatorRow("@maddison_c21", "9821"),
          _buildCreatorRow("@maddison_c21", "9821"),
        ],
      ),
    );
  }

  Widget _buildCreatorRow(String name, String artworks) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.grey[300],
                  child: ClipOval(
                    child: Image.network(
                      'https://picsum.photos/id/100/50/50',
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 15),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(color: Colors.white, fontSize: 11),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Text(
              artworks,
              style: const TextStyle(color: Colors.white, fontSize: 11),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Center(
              child: Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
