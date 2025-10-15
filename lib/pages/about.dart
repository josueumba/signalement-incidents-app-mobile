import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("À propos de Yebisa", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: false,
        foregroundColor: Colors.white,
        backgroundColor: Color.fromARGB(255, 42, 122, 201),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset('assets/images/logo1.png', height: 150),
            ),
            const SizedBox(height: 30),

            const Text("À propos de Yebisa", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 42, 122, 201))),
            const SizedBox(height: 10),
            const Text(
              "Yebisa est une application mobile intelligente conçue pour faciliter la gestion des incidents communautaires au sein de la commune de Matete. Grâce à la géolocalisation et à l’intelligence artificielle, elle permet aux citoyens de signaler rapidement des problèmes rencontrés dans leur environnement.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 25),

            const Text("Notre mission", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color.fromARGB(255, 42, 122, 201))),
            const SizedBox(height: 8),
            const Text(
              "Simplifier la communication entre les citoyens et les autorités locales en offrant :\n\n"
              "• Un signalement rapide et géolocalisé des incidents\n"
              "• Une catégorisation automatique grâce à l’IA\n"
              "• Un suivi en temps réel des signalements\n"
              "• Un tableau de bord d’administration efficace",
              style: TextStyle(fontSize: 16, height: 1.6)
            ),
            const SizedBox(height: 25),

            const Text("Pourquoi Yebisa ?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color.fromARGB(255, 42, 122, 201))),
            const SizedBox(height: 8),
            const Text(
              "Le mot « Yebisa » signifie « Informer » en lingala. "
              "Cette application vise à donner la parole aux citoyens et à responsabiliser les institutions locales en rendant la gestion communautaire plus transparente et participative.",
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 25),

            const Text("Fonctionnalités clés", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color.fromARGB(255, 42, 122, 201))),
            const SizedBox(height: 8),
            const Text(
              "📍 Signalement géolocalisé\n"
              "🧠 IA intégrée pour la classification automatique\n"
              "📊 Tableau de bord pour les administrateurs\n"
              "🔔 Notifications d’évolution\n"
              "🔒 Sécurité et confidentialité des données",
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 25),

            const Text("Équipe de développement", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color.fromARGB(255, 42, 122, 201))),
            const SizedBox(height: 8),
            const Text(
              "Développée par Josué Umba dans le cadre d’un mémoire de licence en Génie Logiciel :\n"
              "« Développement d’un système intelligent de gestion des incidents communautaires à travers une application mobile géolocalisée »\n"
              "Cas d’étude : Commune de Matete",
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 25),

            const Text("Contact", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color.fromARGB(255, 42, 122, 201))),
            const SizedBox(height: 8),
            const Text(
              "📧 tembojosue@gmail.com\n"
              // "🌐 www.yebisa.app\n"
              "📍 Matete, Kinshasa – RDC",
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}