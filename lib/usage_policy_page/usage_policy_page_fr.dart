import 'package:flutter/material.dart';

class UsagePolicyPageFr extends StatelessWidget {
  const UsagePolicyPageFr({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "1. Introduction",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "Bienvenue sur notre application Halal Food Pro. L'application fournit des informations sur le caractère halal ou haram des produits alimentaires en fonction du code-barres scanné ou saisi du produit. En utilisant l'application, vous acceptez de vous conformer et d'être lié par la politique d'utilisation suivante.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "2. Acceptation des conditions",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "En accédant à l'application ou en l'utilisant, vous acceptez d'être lié par la présente politique d'utilisation et par toutes les lois et réglementations applicables. Si vous n'êtes pas d'accord avec une partie de cette politique, vous ne devez pas utiliser l'application.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "3. Responsabilités de l'utilisateur",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "- Exactitude des informations : ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Les utilisateurs sont responsables de l'exactitude des informations saisies dans l'application. L'application s'appuie sur les données fournies par les utilisateurs et sur des bases de données externes pour déterminer le statut halal ou haram des produits.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "- Utilisation appropriée : ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Les utilisateurs doivent utiliser l'application uniquement dans le but pour lequel elle a été conçue. Toute utilisation abusive de l'application, y compris, mais sans s'y limiter, la saisie de fausses informations, l'accès non autorisé ou la perturbation de la fonctionnalité de l'application, est strictement interdite.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "- Usage personnel : ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "L'application est destinée à un usage personnel uniquement. L'utilisation commerciale ou la distribution des données de l'application n'est pas autorisée sans l'accord écrit préalable des développeurs de l'application.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "4. Confidentialité des données",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "- Informations personnelles : ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Nous ne collectons aucune information personnelle auprès des utilisateurs. L'application fonctionne sans nécessiter l'enregistrement de l'utilisateur ou la saisie de données personnelles.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "- Données sur les produits : ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Les informations concernant le statut halal ou haram des produits proviennent de bases de données externes et de contributions d'utilisateurs. Nous ne garantissons pas l'exactitude ou l'exhaustivité de ces informations.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "5. Limitation de la responsabilité",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "- Exactitude des informations : ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Bien que nous nous efforcions de fournir des informations exactes et à jour, l'application peut ne pas toujours refléter le statut halal ou haram le plus récent des produits. Les utilisateurs doivent vérifier l'information de manière indépendante en cas de doute.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "- Performance de l'application : ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Nous ne garantissons pas que l'application sera exempte d'erreurs, d'interruptions ou de failles de sécurité. Les utilisateurs conviennent que l'utilisation de l'application se fait à leurs propres risques.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "6. Modifications de la politique",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "Nous nous réservons le droit de modifier la présente politique d'utilisation à tout moment. Toute modification entrera en vigueur immédiatement après la publication de la politique mise à jour dans l'application. La poursuite de l'utilisation de l'application après l'affichage des modifications constitue votre acceptation de ces modifications.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "7. Reconnaissance",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "En utilisant l'application, vous reconnaissez avoir lu, compris et accepté d'être lié par cette politique d'utilisation.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "Nous vous remercions d'avoir utilisé notre application Halal Food Pro. Nous espérons qu'elle vous aidera à faire des choix alimentaires éclairés.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}