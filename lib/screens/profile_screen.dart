import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔥 BACKGROUND GRADIENT
          Container(
            height: 250,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 🔥 CONTENT
          Column(
            children: [
              const SizedBox(height: 60),

              // AVATAR
              const CircleAvatar(
                radius: 55,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=3",
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Đỗ Quốc Việt",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                "MSV: 20220059",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              // 🔥 CARD INFO
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        color: Colors.grey.withOpacity(0.2),
                      )
                    ],
                  ),
                  child: ListView(
                    children: const [
                      _Item(
                        icon: Icons.email,
                        title: "Email",
                        value: "vietdp03@gmail.com",
                      ),
                      _Item(
                        icon: Icons.phone,
                        title: "SĐT",
                        value: "0971674160",
                      ),
                      _Item(
                        icon: Icons.school,
                        title: "Trường",
                        value: "Đại học Công nghệ Đông Á",
                      ),
                      _Item(
                        icon: Icons.code,
                        title: "Ngành",
                        value: "Công nghệ thông tin",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 🔥 ITEM REUSABLE
class _Item extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _Item({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Text(value),
        ],
      ),
    );
  }
}