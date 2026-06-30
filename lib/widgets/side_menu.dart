import 'package:flutter/material.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const DrawerHeader(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.layers, size: 30, color: Colors.red),
                            SizedBox(width: 8),
                            Text(
                              "Adstacks",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF1E263C)),
                            ),
                          ],
                        ),
                        Divider(),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.orange, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.grey[300],
                      child: ClipOval(
                        child: Image.network(
                          'https://picsum.photos/id/64/150/150',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 40),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Center(child: Text("Pooja Mishra", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
                  const Center(child: Text("Admin", style: TextStyle(color: Colors.grey, fontSize: 12))),
                  const SizedBox(height: 10),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blueAccent),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text("Admin", style: TextStyle(fontSize: 10, color: Colors.blueAccent)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Divider(),
                  _buildMenuItem(Icons.home, "Home", isSelected: true),
                  _buildMenuItem(Icons.people, "Employees"),
                  _buildMenuItem(Icons.calendar_today, "Attendance"),
                  _buildMenuItem(Icons.summarize, "Summary"),
                  _buildMenuItem(Icons.info, "Information"),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("WORKSPACES", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 10)),
                        Icon(Icons.add, size: 14, color: Colors.grey),
                      ],
                    ),
                  ),
                  _buildWorkspaceItem("Adstacks"),
                  _buildWorkspaceItem("Finance"),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          _buildMenuItem(Icons.settings, "Setting"),
          _buildMenuItem(Icons.logout, "Logout"),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, {bool isSelected = false}) {
    return ListTile(
      leading: Icon(icon, color: isSelected ? Colors.black : Colors.grey),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.grey,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      onTap: () {},
    );
  }

  Widget _buildWorkspaceItem(String title) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.grey)),
      trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
      onTap: () {},
    );
  }
}
