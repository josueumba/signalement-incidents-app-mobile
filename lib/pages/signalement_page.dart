import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';

class SignalementPage extends StatefulWidget {
  const SignalementPage({super.key});

  @override
  State<SignalementPage> createState() => SignalementPageState();
}

class SignalementPageState extends State<SignalementPage> {

  final formKey = GlobalKey<FormState>();
  final titreController = TextEditingController();
  final descriptionController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  File? imageFile;

  bool isCheckingLocation = true;
  Position? currentPosition;

  @override
  void initState() {
    super.initState();
    // initialiser la Future une seule fois
    _determinePosition();
  }

  //Récupération de la position actuelle
  Future<void> _determinePosition() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          currentPosition = null;
          isCheckingLocation = false;
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        // utilisateur a refusé -> on laisse currentPosition à null
        setState(() {
          currentPosition = null;
          isCheckingLocation = false;
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition();
      setState(() {
        currentPosition = pos;
        isCheckingLocation = false;
      });
    } catch (e) {
      setState(() {
        currentPosition = null;
        isCheckingLocation = false;
      });
    }
  }

  // Récupération de l'image à partie de la galerie ou de la caméra
  Future<void> _pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        imageFile = File(pickedFile.path);
      });
    }
  }

  Future<void> _pickImageFromCamera() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 42, 122, 201),
        centerTitle: false,
        title: Text("Signaler un incident", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 25))
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 30),
        child: Column(
          children: [
            Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Titre", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: titreController,
                    decoration: InputDecoration(
                      hintText: "Nommer votre signalement",
                      border: OutlineInputBorder()
                    ),
                  ),
                  SizedBox(height: 25),

                  Text("Description", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: descriptionController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: "Ajouter une description",
                      border: OutlineInputBorder(),
                      errorMaxLines: 3
                    ),
                    validator: (value) {
                      if((value == null || value.isEmpty) && imageFile == null) {
                        return "Le champ ne peut pas être nul si aucune image n'est ajoutée";
                      } else {
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: 20),

                  Center(
                    child: InkWell(
                      onTap: (){
                        _pickImageFromGallery();
                      },
                      child: Column(
                        children: [
                          InkWell(
                            onTap: (){
                              _pickImageFromCamera();
                            },
                            child: Container(
                              width: 150,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                borderRadius: BorderRadius.circular(10)
                              ),
                              alignment: Alignment.center,
                              child: Icon(Icons.photo_library, size: 50, color: Colors.white),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text("Ajouter une photo ou vidéo", style: TextStyle(fontWeight: FontWeight.w600)),
                        ],
                      ),
                    )
                    
                  ),
                  SizedBox(height: 30),

                  if (imageFile != null) Center(child: Image.file(imageFile!, width: 200)),
                  if (imageFile != null) SizedBox(height: 30),
                  
                  if (isCheckingLocation) Center(child: CircularProgressIndicator()),
                  // else if (currentPosition != null)
                  //   Text("Latitude: ${currentPosition!.latitude}, Longitude: ${currentPosition!.longitude}", style: TextStyle(fontWeight: FontWeight.bold)),
                  // else
                  //   Text("Localisation non autorisée", style: TextStyle(color: Colors.red)),


                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (){
                        if(formKey.currentState!.validate()) {
                          if(currentPosition == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Veuillez activer la localisation pour envoyer le signalement."),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating
                              )
                            );
                            return;
                          }
                          // Soumettre le formulaire
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Signalement envoyé avec succès!"),
                              backgroundColor: Colors.green,
                              behavior: SnackBarBehavior.floating
                            )
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 55, 143, 232),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0))
                      ),
                      child: Text("Envoyer", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))
                    ),
                  )
                ],
              )
            )
          ],
        ),
      ),
    );
  }

}