import 'package:flutter/material.dart';
import 'package:signalement_incidents/pages/about.dart';
import 'package:signalement_incidents/pages/mes_signalements.dart';
import 'package:signalement_incidents/pages/profil.dart';
import 'package:signalement_incidents/pages/signalement_page.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 42, 122, 201),
        centerTitle: false,
        title: const Padding(
          padding: EdgeInsets.only(left: 20),
          child: Text("Accueil", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30)),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (String value) {
              if (value == 'profil') {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePage()));
              } else if (value == 'about') {
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context){
                      return AboutPage();
                    }
                  )
                );
              } else if (value == 'deconnexion') {
                // Gérer la déconnexion
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: 'profil',
                child: Row(children: [Icon(Icons.person, size: 16, color: Colors.black), SizedBox(width: 5), Text('Profil')])
              ),
              const PopupMenuItem(
                value: 'about',
                child: Row(children: [Icon(Icons.help_outline, size: 16, color: Colors.black), SizedBox(width: 5), Text('À propos')]),
              ),
              const PopupMenuItem(
                value: 'deconnexion',
                child: Row(children: [Icon(Icons.logout, size: 16, color: Colors.black), SizedBox(width: 5), Text('Déconnexion')])
              ),
            ],
          ),
        ],
      ),


      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 40, left: 20, right: 20, bottom: 20),
        child: Column(
          children: [
            GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context){
                      return SignalementPage();
                    }
                  )
                );
              },
              child: Container(
                padding: EdgeInsets.all(40),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 55, 143, 232),
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/danger.png", width: 70, color: Colors.white),
                    Text("Signaler un incident", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Mes signalements", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                TextButton(
                  onPressed: (){
                    Navigator.push(
                      context, 
                      MaterialPageRoute(
                        builder: (context){
                          return MesSignalements();
                        }
                      )
                    );
                  },
                  child: Text("Voir plus...", style: TextStyle(color: Color.fromARGB(255, 55, 143, 232)))
                )
              ],
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 7,
              itemBuilder: (context, index){
                return Card(
                  elevation: 2, // ombre
                  margin: EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: Image.asset("assets/images/logo_feu.png"),
                    title: Text("Incendie"),
                    subtitle: Text("20 min"),
                    trailing: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text("Traité", style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                    ),
                  ),
                );
              }
            )
            
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context){
                return SignalementPage();
              }
            )
          );
        },
        backgroundColor: Color.fromARGB(255, 55, 143, 232),
        child: Image.asset("assets/images/danger.png", width: 40, color: Colors.white)
      ),
    );
  }

}