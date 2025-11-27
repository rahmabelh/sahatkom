import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'login_page.dart';
import 'firebase_options.dart';
import 'doctor_page.dart';
import 'screens/rendezvous_validation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const SahatkomApp());
}

class SahatkomApp extends StatelessWidget {
  const SahatkomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sahatkom',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

// ------------------------------------------------------
// SERVICE CARD COMPONENT
// ------------------------------------------------------
class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 250,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(icon, size: 60, color: Colors.teal),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// SPECIALTY CARD COMPONENT
// ------------------------------------------------------
class SpecialtyCard extends StatelessWidget {
  final IconData icon;
  final String name;

  const SpecialtyCard({
    super.key,
    required this.icon,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(icon, size: 50, color: Colors.teal),
            const SizedBox(height: 15),
            Text(
              name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// HOME PAGE
// ------------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sahatkom'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          Container(
            width: 200,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Recherche...',
                hintStyle: const TextStyle(color: Colors.white70),
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: Colors.teal.shade700,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Colors.white),
              cursorColor: Colors.white,
              onSubmitted: (query) {
                print('Search query: $query');
              },
            ),
          ),
          const SizedBox(width: 10),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
              );
            },
            child: const Text(
              'Login',
              style: TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------------------- HERO SECTION ----------------------
            Container(
              width: double.infinity,
              height: 500,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.teal.shade700, Colors.teal.shade400],
                ),
              ),
              child: Container(
                color: Colors.black.withOpacity(0.3),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.medical_services, size: 100, color: Colors.white),
                      const SizedBox(height: 20),
                      const Text(
                        'Bienvenue à Sahatkom',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Prenez rendez-vous avec vos docteurs facilement',
                        style: TextStyle(color: Colors.white70, fontSize: 24),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),

                      // ---------- Bouton Voir les médecins ----------
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DoctorPage(
                                name: "Nour",
                                lastname: "Ben Ali",
                                speciality: "Cardiologue",
                                location: "Hôpital Charles Nicolle, Tunis",
                                image: "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 18,
                          ),
                          backgroundColor: Colors.orange.shade600,
                          foregroundColor: Colors.white,
                          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text('Voir les médecins'),
                      ),

                      const SizedBox(height: 20),

                      // ---------- Bouton Réserver un rendez-vous ----------
                      ElevatedButton(
                        onPressed: () {
                          // Navigation directe vers la page de réservation
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DoctorPage(
                                name: "Nour",
                                lastname: "Ben Ali",
                                speciality: "Cardiologue",
                                location: "Hôpital Charles Nicolle, Tunis",
                                image: "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 18,
                          ),
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.teal,
                          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                            side: BorderSide(color: Colors.teal.shade700),
                          ),
                        ),
                        child: const Text('Réserver un rendez-vous'),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ---------------------- SERVICES ----------------------
            Container(
              padding: const EdgeInsets.all(40.0),
              color: Colors.grey.shade50,
              child: Column(
                children: [
                  const Text(
                    'Nos Services',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Découvrez tous nos services médicaux',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 40),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: const [
                      ServiceCard(
                        icon: Icons.calendar_today,
                        title: 'Prise de Rendez-vous',
                        description:
                            'Réservez des rendez-vous avec des spécialistes en quelques clics. Simple, rapide et efficace.',
                      ),
                      ServiceCard(
                        icon: Icons.video_call,
                        title: 'Consultations en Ligne',
                        description:
                            'Consultez des médecins qualifiés depuis le confort de votre maison via visioconférence.',
                      ),
                      ServiceCard(
                        icon: Icons.medical_information,
                        title: 'Dossiers Médicaux',
                        description:
                            'Accédez et gérez vos dossiers médicaux en toute sécurité. Vos données sont protégées.',
                      ),
                      ServiceCard(
                        icon: Icons.medication,
                        title: 'Ordonnances Numériques',
                        description:
                            'Recevez vos ordonnances directement sur votre application. Plus besoin de papier.',
                      ),
                      ServiceCard(
                        icon: Icons.notifications,
                        title: 'Rappels Intelligents',
                        description:
                            'Ne manquez plus aucun rendez-vous grâce à nos rappels par SMS et notification.',
                      ),
                      ServiceCard(
                        icon: Icons.analytics,
                        title: 'Suivi Médical',
                        description:
                            'Suivez votre état de santé et partagez les données avec votre médecin traitant.',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ---------------------- SPECIALTIES ----------------------
            Container(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                children: [
                  const Text(
                    'Spécialités Médicales',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Trouvez le spécialiste qu\'il vous faut',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 40),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: const [
                      SpecialtyCard(icon: Icons.favorite, name: "Cardiologie"),
                      SpecialtyCard(icon: Icons.visibility, name: "Ophtalmologie"),
                      SpecialtyCard(icon: Icons.child_care, name: "Pédiatrie"),
                      SpecialtyCard(icon: Icons.spa, name: "Dermatologie"),
                      SpecialtyCard(icon: Icons.psychology, name: "Psychiatrie"),
                      SpecialtyCard(icon: Icons.woman, name: "Gynécologie"),
                      SpecialtyCard(icon: Icons.accessible, name: "Orthopédie"),
                      SpecialtyCard(icon: Icons.health_and_safety, name: "Dentiste"),
                      SpecialtyCard(icon: Icons.hearing, name: "ORL"),
                      SpecialtyCard(icon: Icons.local_hospital, name: "Médecine Générale"),
                    ],
                  ),
                ],
              ),
            ),

            // ---------------------- STATISTIQUES ----------------------
            Container(
              padding: const EdgeInsets.all(40.0),
              color: Colors.teal.shade50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatistic('50+', 'Médecins', Icons.medical_services),
                  _buildStatistic('10K+', 'Patients', Icons.people),
                  _buildStatistic('15+', 'Spécialités', Icons.local_hospital),
                  _buildStatistic('98%', 'Satisfaction', Icons.sentiment_satisfied_alt),
                ],
              ),
            ),

            // ---------------------- TÉMOIGNAGES ----------------------
            Container(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                children: [
                  const Text(
                    'Ce que disent nos patients',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                  const SizedBox(height: 40),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildTestimonial(
                          'Sarah M.',
                          'Très pratique ! J\'ai pu prendre rendez-vous avec un cardiologue en 2 minutes.',
                          Icons.star, Icons.star, Icons.star, Icons.star, Icons.star,
                        ),
                        const SizedBox(width: 20),
                        _buildTestimonial(
                          'Mohamed K.',
                          'Service exceptionnel. Mon médecin était disponible immédiatement en ligne.',
                          Icons.star, Icons.star, Icons.star, Icons.star, Icons.star_half,
                        ),
                        const SizedBox(width: 20),
                        _buildTestimonial(
                          'Leila B.',
                          'L\'application est intuitive et les rappels m\'ont beaucoup aidée.',
                          Icons.star, Icons.star, Icons.star, Icons.star, Icons.star,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ---------------------- FOOTER ----------------------
            Container(
              color: Colors.teal.shade800,
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Sahatkom',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Votre santé, notre priorité',
                            style: TextStyle(color: Colors.teal.shade200),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Contact',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text('+216 12 345 678', style: TextStyle(color: Colors.teal.shade200)),
                          Text('contact@sahatkom.tn', style: TextStyle(color: Colors.teal.shade200)),
                          Text('Tunis, Tunisia', style: TextStyle(color: Colors.teal.shade200)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Liens rapides',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => LoginPage()),
                              );
                            },
                            child: Text('Connexion', style: TextStyle(color: Colors.teal.shade200)),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DoctorPage(
                                    name: "Nour",
                                    lastname: "Ben Ali",
                                    speciality: "Cardiologue",
                                    location: "Hôpital Charles Nicolle, Tunis",
                                    image: "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
                                  ),
                                ),
                              );
                            },
                            child: Text('Médecins', style: TextStyle(color: Colors.teal.shade200)),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => RendezVousValidationScreen()),
                              );
                            },
                            child: Text('Rendez-vous', style: TextStyle(color: Colors.teal.shade200)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Divider(color: Colors.teal),
                  const SizedBox(height: 20),
                  const Center(
                    child: Text(
                      '© 2024 Sahatkom. Tous droits réservés.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatistic(String number, String text, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 40, color: Colors.teal),
        const SizedBox(height: 10),
        Text(
          number,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal),
        ),
        Text(
          text,
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildTestimonial(String name, String comment, IconData star1, IconData star2, IconData star3, IconData star4, IconData star5) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(star1, color: Colors.amber, size: 20),
              Icon(star2, color: Colors.amber, size: 20),
              Icon(star3, color: Colors.amber, size: 20),
              Icon(star4, color: Colors.amber, size: 20),
              Icon(star5, color: Colors.amber, size: 20),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            comment,
            style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Text(
            name,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
          ),
        ],
      ),
    );
  }
}