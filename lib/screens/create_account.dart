import 'package:flutter/material.dart';
import 'rendezvous_validation.dart';

class CreateAccountScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController telephoneController = TextEditingController();

  void _createAccountAndValidate(BuildContext context) {
    if (emailController.text.isNotEmpty && 
        passwordController.text.isNotEmpty &&
        nomController.text.isNotEmpty &&
        prenomController.text.isNotEmpty) {
      
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Compte Créé'),
          content: Text('Votre compte client a été créé avec succès!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Fermer le dialog
                // Retour à la validation de rendez-vous
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => RendezVousValidationScreen()),
                );
              },
              child: Text('Continuer vers la validation'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs obligatoires')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Créer un Compte Client'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                'Vous devez avoir un compte client pour réserver un rendez-vous',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              
              TextField(
                controller: nomController,
                decoration: InputDecoration(
                  labelText: 'Nom *',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              
              TextField(
                controller: prenomController,
                decoration: InputDecoration(
                  labelText: 'Prénom *',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email *',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),
              
              TextField(
                controller: telephoneController,
                decoration: InputDecoration(
                  labelText: 'Téléphone',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 16),
              
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Mot de passe *',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 24),
              
              ElevatedButton(
                onPressed: () => _createAccountAndValidate(context),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: Text('Créer le Compte et Continuer'),
              ),
              
              SizedBox(height: 16),
              
              TextButton(
                onPressed: () {
                  // Retour à l'accueil
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: Text('Retour à l\'accueil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}