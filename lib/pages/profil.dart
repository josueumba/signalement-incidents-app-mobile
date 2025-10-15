import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 42, 122, 201),
        title: const Text("Mon profil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: false,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    // backgroundImage: AssetImage('assets/profile_placeholder.png'),
                    backgroundColor: Color.fromARGB(255, 231, 198, 78),
                    child: Icon( Icons.person, size: 50, color: Colors.white)
                  ),
                  const SizedBox(height: 15),
                  const Text("Josué Umba", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 42, 122, 201))),
                  const SizedBox(height: 5),
                  const Text("Citoyen de Matete", style: TextStyle(fontSize: 16, color: Colors.black)),
                ],
              ),
            ),
            const SizedBox(height: 30),

            Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 244, 247, 251),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: const [
                  ProfileItem(
                    icon: Icons.email,
                    title: "Email",
                    value: "tembojosue@gmail.com",
                  ),
                  Divider(),
                  ProfileItem(
                    icon: Icons.phone,
                    title: "Téléphone",
                    value: "+243 855 790 597",
                  ),
                  Divider(),
                  ProfileItem(
                    icon: Icons.location_on,
                    title: "Adresse",
                    value: "Matete, Kinshasa – RDC",
                  ),
                  Divider(),
                  ProfileItem(
                    icon: Icons.calendar_today,
                    title: "Membre depuis",
                    value: "Octobre 2025",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            Column(
              children: [
                // ElevatedButton.icon(
                //   onPressed: () {},
                //   icon: const Icon(Icons.edit, color: Colors.white),
                //   label: const Text(
                //     "Modifier mon profil",
                //     style: TextStyle(fontSize: 16, color: Colors.white),
                //   ),
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: const Color.fromARGB(255, 42, 122, 201),
                //     minimumSize: const Size(double.infinity, 50),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //   ),
                // ),
                // const SizedBox(height: 15),

                ElevatedButton.icon(
                  onPressed: () {
                    // Gérer la déconnexion
                  },
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text("Se déconnecter", style: TextStyle(fontSize: 16, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Composant réutilisable pour afficher les infos du profil
class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color.fromARGB(255, 42, 122, 201)),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
