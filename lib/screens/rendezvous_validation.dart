import 'package:flutter/material.dart';
import 'create_account.dart';

class RendezVousValidationScreen extends StatefulWidget {
  @override
  _RendezVousValidationScreenState createState() => _RendezVousValidationScreenState();
}

class _RendezVousValidationScreenState extends State<RendezVousValidationScreen> {
  bool _hasClientAccount = false;
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    _checkAccountStatus();
  }

  // Simulation de vérification du compte client
  Future<void> _checkAccountStatus() async {
    // Simuler un délai de vérification
    await Future.delayed(Duration(seconds: 2));
    
    // Pour la démo, on suppose que l'utilisateur n'a pas de compte
    setState(() {
      _hasClientAccount = false; // Changez à true pour tester la validation réussie
      _isChecking = false;
    });

    // Redirection automatique si pas de compte
    if (!_hasClientAccount) {
      _redirectToCreateAccount();
    }
  }

  void _redirectToCreateAccount() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => CreateAccountScreen()),
    );
  }

  void _validateRendezVous() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Rendez-vous Validé'),
        content: Text('Votre rendez-vous a été validé avec succès!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Fermer le dialog
              Navigator.pop(context); // Retour à l'accueil
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Validation Rendez-vous'),
      ),
      body: _isChecking
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text('Vérification de votre compte client...'),
                ],
              ),
            )
          : _hasClientAccount
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle, size: 80, color: Colors.green),
                      SizedBox(height: 20),
                      Text(
                        'Compte client vérifié!',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      Text('Vous pouvez maintenant valider votre rendez-vous'),
                      SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: _validateRendezVous,
                        child: Text('Valider le Rendez-vous'),
                      ),
                    ],
                  ),
                )
              : Container(), // Ne devrait jamais arriver ici à cause de la redirection automatique
    );
  }
}