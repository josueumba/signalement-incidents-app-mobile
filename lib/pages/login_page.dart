import 'package:flutter/material.dart';
import 'package:signalement_incidents/pages/about.dart';
import 'package:signalement_incidents/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordConfirmationController = TextEditingController();

  bool isLogin = true;
  bool isVisiblePW = true;
  bool isVisiblePWC = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 243, 239, 239),
        centerTitle: false,
        title: Text(isLogin ? "Se connecter" : "S'inscrire"),
        actions: [
          IconButton(
            onPressed: (){
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context){
                    return AboutPage();
                  }
                )
              );
            }, 
            icon: Icon(Icons.help_outline)
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email_outlined),
                  labelText: "Email",
                  hintText: "Entrer votre email",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if(value == null || value.isEmpty) {
                    return "Ce champ ne peut pas être nul";
                  } else if(!value.contains("@") || !value.contains(".")) {
                    return "Veuillez renseigner le bon format";
                  } else {
                    return null;
                  }
                },
              ),
              SizedBox(height: 20),

              TextFormField(
                controller: passwordController,
                obscureText: isVisiblePW,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock_outline),
                  labelText: "Mot de Passe",
                  hintText: "Entrer votre mot de passe",
                  suffixIcon: IconButton(
                    onPressed: (){
                      setState(() {
                        isVisiblePW = !isVisiblePW;
                      });
                    }, 
                    icon: Icon(isVisiblePW ? Icons.visibility_outlined : Icons.visibility_off_outlined)
                  ),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if(value == null || value.isEmpty) {
                    return "Ce champ ne peut pas être nul";
                  } else if(value.length < 6) {
                    return "Le mot de passe doit contenir au moins 6 caractères";
                  } else {
                    return null;
                  }
                },
              ),
              if(isLogin) TextButton(
                onPressed: (){}, 
                child: Text("Mot de passe oublié?", style: TextStyle(color: Color.fromARGB(255, 55, 143, 232), fontWeight: FontWeight.bold))
              ),
              SizedBox(height: isLogin ? 0 : 30),

              if(!isLogin) TextFormField(
                controller: passwordConfirmationController,
                obscureText: isVisiblePWC,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock_outline),
                  labelText: "Confirmation Mot de Passe",
                  hintText: "Confirmer votre mot de passe",
                  suffixIcon: IconButton(
                    onPressed: (){
                      setState(() {
                        isVisiblePWC = !isVisiblePWC;
                      });
                    }, 
                    icon: Icon(isVisiblePWC ? Icons.visibility_outlined : Icons.visibility_off_outlined)
                  ),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if(value != passwordController.text) {
                    return "Les 2 mots de passe doivent être identiques";
                  } else {
                    return null;
                  }
                },
              ),
              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (){
                    if(formKey.currentState!.validate()) {
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(
                          builder: (context){
                            return MyHomePage();
                          }
                        )
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 55, 143, 232),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0)
                    )
                  ),
                  child: Text(isLogin ? "Se connecter" : "S'inscrire", style: TextStyle(fontSize: 18))
                ),
              ),
              SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: (){}, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 214, 10),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0)
                    )
                  ),
                  icon: Image.asset("assets/images/google_logo.png", width: 25),
                  label: Text("Continuez avec Google"),
                ),
              ), SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(isLogin ? "Vous n'avez pas de compte?" : "Vous avez déjà un compte?"),
                  TextButton(
                    onPressed: (){
                      setState(() {
                        isLogin = !isLogin;
                      });
                    },
                    child: Text(isLogin ? "S'inscrire" : "Se connecter", style: TextStyle(color: Color.fromARGB(255, 55, 143, 232), fontWeight: FontWeight.bold))
                  )
                ],
              )
            ],
          )
        )
      ),
    );
  }

}