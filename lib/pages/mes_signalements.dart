import 'package:flutter/material.dart';

class MesSignalements extends StatefulWidget {
  const MesSignalements({super.key});

  @override
  State<MesSignalements> createState() => MesSignalementsState();
}

class MesSignalementsState extends State<MesSignalements> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 42, 122, 201),
        centerTitle: false,
        title: Text("Mes Signalements", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25))
      ),

      body: Padding(
        padding: EdgeInsets.only(top: 10, bottom: 20, right: 20, left: 20),
        child: ListView.builder(
          itemCount: 20,
          itemBuilder: (context, index){
            return Card(
              margin: EdgeInsets.symmetric(vertical: 5),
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
        ),
      ) 
    );
  }

}