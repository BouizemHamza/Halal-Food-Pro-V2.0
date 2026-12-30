import 'package:flutter/material.dart';

class ExplanationPageDe extends StatelessWidget {
  const ExplanationPageDe({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Halal-Lebensmittel ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D5C2D),
                ),
              ),
              const TextSpan(
                text: "sind Lebensmittel, die den islamischen Speisevorschriften gemäß der Scharia entsprechen. Hier sind einige grundlegende Merkmale von Halal-Lebensmitteln:",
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
                text: "1. Fleisch: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Es muss von einem Tier stammen, das nach der islamischen Methode geschlachtet wurde, bei der der Name Gottes beim Schlachten erwähnt wird und die Kehle, die Speiseröhre und die Hauptadern des Tieres schnell und mit minimalen Schmerzen durchgeschnitten werden.",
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
                text: "2. Meeresfrüchte: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Meeresfrüchte sind in der Regel halal und können ohne besondere Einschränkungen verzehrt werden.",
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
                text: "3. Alkoholfrei: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Lebensmittel dürfen keinen Alkohol oder aus Alkohol gewonnene Zutaten enthalten.",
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
                text: "4. Abwesenheit von haramen Substanzen: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Die Lebensmittel dürfen keine anderen verbotenen Substanzen wie Blut, Schweinefleisch und seine Derivate oder aasfressende Tiere enthalten.",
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
                text: "5. Zusatzstoffe und Zutaten: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Alle zusätzlichen Zutaten (z. B. Konservierungsmittel, Aromen, Farbstoffe) müssen mit den islamischen Gesetzen übereinstimmen.",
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
            text: "Lebensmittel, die diese Kriterien erfüllen, gelten als halal und sind für den muslimischen Verzehr geeignet.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "Haram-Lebensmittel ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8E2418),
                ),
              ),
              TextSpan(
                text: "sind Lebensmittel, die nach islamischem Recht als verboten gelten. Hier sind einige der wichtigsten Beispiele für haram Lebensmittel:",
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
                text: "1. Schweinefleisch und seine Derivate: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Schweinefleisch und alle seine Derivate sind im Islam streng verboten.",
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
                text: "2. Tote Tiere: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Tiere, die ohne eine legale Schlachtung oder eine Schlachtmethode, die nicht dem islamischen Recht entspricht, gestorben sind.",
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
                text: "3. Blut und seine Derivate: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Der Verzehr von Blut in all seinen Formen, einschließlich geronnenem Blut, ist verboten.",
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
                text: "4. Wilde Raubtiere und Krallenvögel: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Löwen, Tiger, Falken und Adler.",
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
                text: "5. Alkohol und alkoholische Getränke: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Der Konsum von Alkohol und seine Verwendung beim Kochen ist ebenfalls verboten.",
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
                text: "6. Lebensmittel, die mit haramen Substanzen verunreinigt sind: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Wenn ein Halal-Lebensmittel mit Haram-Stoffen verunreinigt ist, wird es ebenfalls haram.",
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
            text: "Diese Lebensmittel und Getränke sind nach den islamischen Speisegesetzen zu meiden.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Mushbooh-Lebensmittel ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7A4D00),
                ),
              ),
              const TextSpan(
                text: "sind solche, deren Herkunft nicht eindeutig feststellbar ist oder bei denen es Unterschiede in der Bewertung gibt.",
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
            text: "Sie können einen Blick auf die verdächtigen Inhaltsstoffe werfen, wobei jeder Nutzer selbst entscheidet.",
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