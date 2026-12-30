import 'package:flutter/material.dart';

class AboutPageDe extends StatelessWidget {
  const AboutPageDe({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "Willkommen bei Halal Food Pro, dem perfekten Tool für alle Muslime, die sich gerne halal ernähren.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            text: "Mithilfe der fortschrittlichen Barcode-Scantechnologie kann unsere App feststellen, ob die Lebensmittel den strengen islamischen Normen entsprechen oder nicht.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text(
            "Wie funktioniert die App?",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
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
                text: "- Scannen Sie den Barcode: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Richten Sie einfach die Kamera Ihres Handys auf den Strichcode eines beliebigen Lebensmittels, und die App scannt ihn automatisch.",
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
                text: "- Inhaltsstoffe analysieren: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Die App nutzt eine umfangreiche Datenbank, um die Inhaltsstoffe zu analysieren und zu überprüfen, ob sie in Übereinstimmung mit dem islamischen Recht bezogen und verarbeitet wurden.",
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
                text: "- Sofortige Ergebnisse: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Sie erhalten sofortige Ergebnisse, die zeigen, ob ein Produkt halal oder haram ist.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text(
            "Zusätzliche Funktionen",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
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
                text: "- Regelmäßige Aktualisierungen: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Unsere Datenbank wird regelmäßig aktualisiert, um Genauigkeit und Qualität zu gewährleisten.",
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
                text: "- Benutzerfreundliche Schnittstelle: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Die App ist so konzipiert, dass sie für alle Altersgruppen einfach zu bedienen ist.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text(
            "Warum Halal Food Pro?",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "Mit Halal Food Pro genießen Sie Vertrauen und Gewissheit bei jedem Bissen. Wir helfen Ihnen, Ihre Werte mit Leichtigkeit zu leben, indem Sie sicher sein können, dass Ihr Essen den Anforderungen Ihrer Religion entspricht.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            text: "Treten Sie jetzt der Halal Food Pro Community bei und erleben Sie eine einfachere und sicherere Art, Halal-Lebensmittel zu prüfen, wo immer Sie sind!",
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