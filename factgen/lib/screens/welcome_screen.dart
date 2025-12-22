import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  Future<void> _completeOnboarding(
    BuildContext context,
    String routeName,
  ) async {
    // 1. On récupère l'instance de SharedPreferences via Provider
    final prefs = context.read<SharedPreferences>();

    // 2. On enregistre que l'onboarding est terminé
    await prefs.setBool('showOnboarding', false);

    // 3. On navigue vers la destination (Login ou Signup)
    if (context.mounted) {
      Navigator.pushNamed(context, routeName);
    }
  }

  // Données pour le défilement
  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Gérez vos factures",
      "desc":
          "Créez et envoyez des factures professionnelles en quelques secondes.",
      "image":
          "https://cdn-icons-png.flaticon.com/512/1055/1055644.png", // Remplace par tes assets
    },
    {
      "title": "Suivez vos clients",
      "desc":
          "Gardez un historique clair de vos clients et de leurs paiements.",
      "image": "https://cdn-icons-png.flaticon.com/512/4149/4149883.png",
    },
    {
      "title": "Analysez vos revenus",
      "desc":
          "Visualisez votre croissance avec des tableaux de bord intuitifs.",
      "image": "https://cdn-icons-png.flaticon.com/512/3590/3590060.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Zone du carrousel (Images + Texte)
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) => setState(() => _currentPage = value),
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) => _buildPageContent(
                  index,
                  _onboardingData[index]["title"]!,
                  _onboardingData[index]["desc"]!,
                  _onboardingData[index]["image"]!,
                  colorScheme,
                ),
              ),
            ),

            // 2. Indicateurs de page (Points)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _onboardingData.length,
                (index) => _buildDot(index, colorScheme),
              ),
            ),

            const Spacer(),

            // 3. Boutons d'action (Design Squircle)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  // BOUTON REGISTER (Plein)
                  // BOUTON REGISTER
                  _buildPrimaryButton(
                    label: "Créer un compte",
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      _completeOnboarding(
                        context,
                        '/signup',
                      ); // Utilise la nouvelle fonction
                    },
                    colorScheme: colorScheme,
                  ),

                  const SizedBox(height: 12),

                  // BOUTON LOGIN
                  _buildSecondaryButton(
                    label: "Se connecter",
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      _completeOnboarding(
                        context,
                        '/login',
                      ); // Utilise la nouvelle fonction
                    },
                    colorScheme: colorScheme,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Contenu d'une page du carrousel
  Widget _buildPageContent(
    int index,
    String title,
    String desc,
    String image,
    ColorScheme colors,
  ) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            image,
            height: 200,
          ), // Utilise Image.asset pour tes fichiers
          const SizedBox(height: 40),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: colors.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  // Petits points indicateurs
  Widget _buildDot(int index, ColorScheme colors) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: _currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index
            ? colors.primary
            : colors.primary.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  // Bouton Primaire (S'enregistrer)
  Widget _buildPrimaryButton({
    required String label,
    required VoidCallback onPressed,
    required ColorScheme colorScheme,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Bouton Secondaire (Login)
  Widget _buildSecondaryButton({
    required String label,
    required VoidCallback onPressed,
    required ColorScheme colorScheme,
    required bool isDark,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: colorScheme.onSurface.withOpacity(0.12)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
