import 'package:factgen/screens/client_screen.dart';
import 'package:factgen/screens/dashboard_screen.dart';
import 'package:factgen/screens/invoice_screen.dart';
import 'package:factgen/screens/settings_screen.dart';
import 'package:factgen/widgets/invoices/invoice_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // <--- INDISPENSABLE pour le retour haptique

class HomePage extends StatefulWidget {
  
  final ThemeMode currentTheme;
  final ValueChanged<ThemeMode> onThemeChanged;

  const HomePage({
    super.key,
    required this.currentTheme,
    required this.onThemeChanged,
    required ThemeMode themeMode,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

// Ajout du mixin "with SingleTickerProviderStateMixin" pour l'animation
class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  
  // Déclaration des variables d'animation
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 100),
  );

  late final Animation<double> _scaleAnimation = Tween<double>(begin: 1.0, end: 0.85).animate(
    CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
  );

  late final List<Widget> screens = [
    const DashboardScreen(),
    const ClientsScreen(),
    const Center(child: Text("Ajouter")), 
    const InvoicesScreen(),
    SettingsScreen(
      currentTheme: widget.currentTheme,
      onThemeChanged: widget.onThemeChanged,
    ),
  ];

  final List<String> screenTitles = const [
    'Dashboard',
    'Clients',
    'Nouvelle Facture',
    'Factures',
    'Paramètres',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Fonctions pour gérer le rebond au toucher
  void _onTapDown(TapDownDetails details) => _controller.forward();
  void _onTapUp(TapUpDetails details) => _controller.reverse();
  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(screenTitles[currentIndex]),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.home_outlined, 'Dashboard'),
              _buildNavItem(1, Icons.person_outline, 'Clients'),
              
              // BOUTON CENTRAL ANIMÉ
              _buildCenterButton(colorScheme, isDark),

              _buildNavItem(3, Icons.receipt_long_outlined, 'Factures'),
              _buildNavItem(4, Icons.settings_outlined, 'Paramètres'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCenterButton(ColorScheme colorScheme, bool isDark) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: () {
        // --- RETOUR HAPTIQUE ---
        HapticFeedback.lightImpact(); 

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const InvoiceFormScreen()),
        );
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: 58,
          height: 54,
          decoration: BoxDecoration(
            color: isDark
                ? colorScheme.onSurface.withOpacity(0.15)
                : colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(
            Icons.add,
            size: 32,
            color: isDark ? Colors.white : colorScheme.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = currentIndex == index;
    final color = isSelected
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.onSurface.withOpacity(0.5);

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick(); // Petite vibration aussi pour les onglets
        setState(() => currentIndex = index);
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 65,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}