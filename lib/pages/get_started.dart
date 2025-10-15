import 'package:flutter/material.dart';
import 'package:signalement_incidents/pages/login_page.dart';

class GetStarted extends StatefulWidget {
  const GetStarted({super.key});

  @override
  State<GetStarted> createState() => GetStartedState();
}

class GetStartedState extends State<GetStarted> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo3.png", width: 400),
            SizedBox(height: 10),

            Text("Signaler les incidents de votre commune", style: TextStyle(fontSize: 22), textAlign: TextAlign.center),
            SizedBox(height: 30),

            SizedBox(
              child: ElevatedButton(
                onPressed: (){
                  Navigator.pushReplacement(
                    context, 
                    MaterialPageRoute(
                      builder: (context){
                        return LoginPage();
                      }
                    )
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 55, 143, 232)
                ), 
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: Text("Commencer", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                )
              ),
            )
          ],
        ),
      ),
    );
  }

}