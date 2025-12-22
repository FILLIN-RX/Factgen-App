import 'package:flutter/material.dart';

class ClientSummaryHeader extends StatelessWidget {
  final int totalClients;
  final List<String> avatarUrls;

  const ClientSummaryHeader({
    super.key,
    required this.totalClients,
    required this.avatarUrls,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Partie Gauche : Texte
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Client',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                '$totalClients Clients',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          
          // Partie Droite : Empilement d'avatars
          _buildAvatarStack(),
        ],
      ),
    );
  }

  Widget _buildAvatarStack() {
    // On limite l'affichage à 3 avatars + le badge de reste
    int maxPreview = 3;
    int displayCount = avatarUrls.length > maxPreview ? maxPreview : avatarUrls.length;
    double overlap = 25.0; // Distance de chevauchement

    return SizedBox(
      height: 45,
      width: (displayCount + 1) * overlap + 10,
      child: Stack(
        children: [
          // Génération des avatars d'utilisateurs
          for (int i = 0; i < displayCount; i++)
            Positioned(
              left: i * overlap,
              child: _buildCircleAvatar(avatarUrls[i]),
            ),
          
          // Cercle bleu avec le "+X"
          if (totalClients > displayCount)
            Positioned(
              left: displayCount * overlap,
              child: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                alignment: Alignment.center,
                child: Text(
                  '+${totalClients - displayCount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCircleAvatar(String url) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        image: DecorationImage(
          image: NetworkImage(url),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}