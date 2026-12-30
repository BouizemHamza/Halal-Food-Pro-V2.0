import 'package:flutter/material.dart';

class UsagePolicyPageDe extends StatelessWidget {
  const UsagePolicyPageDe({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "1. Einführung",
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
            text: "Willkommen bei unserer Halal Food Pro App. Die App bietet Informationen darüber, ob Lebensmittelprodukte halal oder haram sind, basierend auf dem gescannten oder eingegebenen Barcode des Produkts. Durch die Nutzung der App erklären Sie sich damit einverstanden, die folgenden Nutzungsrichtlinien einzuhalten und an diese gebunden zu sein.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "2. Akzeptanz der Bedingungen",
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
            text: "Indem Sie auf die App zugreifen oder sie nutzen, erklären Sie sich mit dieser Nutzungsrichtlinie und allen geltenden Gesetzen und Vorschriften einverstanden. Wenn Sie mit irgendeinem Teil dieser Richtlinie nicht einverstanden sind, dürfen Sie die App nicht nutzen.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "3. Verantwortlichkeiten der Nutzer",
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
                text: "- Richtigkeit der Informationen: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Die Nutzer sind für die Richtigkeit der in die App eingegebenen Informationen verantwortlich. Die App stützt sich auf vom Benutzer bereitgestellte Daten und externe Datenbanken, um den Halal- oder Haram-Status von Produkten zu bestimmen.",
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
                text: "- Angemessene Nutzung: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Die Nutzer dürfen die App nur für den vorgesehenen Zweck verwenden. Jegliche missbräuchliche Nutzung der App, einschließlich, aber nicht beschränkt auf die Eingabe falscher Informationen, unbefugten Zugriff oder die Störung der App-Funktionalität, ist strengstens untersagt.",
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
                text: "- Persönliche Nutzung: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Die App ist nur für die persönliche Nutzung bestimmt. Die kommerzielle Nutzung oder Verbreitung der Daten der App ist ohne vorherige schriftliche Zustimmung der App-Entwickler nicht gestattet.",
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
            text: "4. Schutz der Daten",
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
                text: "- Persönliche Informationen: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Wir sammeln keine persönlichen Daten von Benutzern. Die App funktioniert, ohne dass der Benutzer sich registrieren oder persönliche Daten eingeben muss.",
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
                text: "- Produktdaten: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Die Informationen über den Halal- oder Haram-Status von Produkten stammen aus externen Datenbanken und Benutzerbeiträgen. Wir übernehmen keine Garantie für die Richtigkeit oder Vollständigkeit dieser Informationen.",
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
            text: "5. Einschränkung der Haftung",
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
                text: "- Genauigkeit der Informationen: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Obwohl wir uns bemühen, genaue und aktuelle Informationen bereitzustellen, kann es sein, dass die App nicht immer den aktuellsten Halal- oder Haram-Status von Produkten wiedergibt. Nutzer sollten die Informationen im Zweifelsfall selbst überprüfen.",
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
                text: "- Leistung der App: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Wir garantieren nicht, dass die App frei von Fehlern, Unterbrechungen oder Sicherheitsverletzungen sein wird. Die Nutzer erklären sich damit einverstanden, dass die Nutzung der App auf ihr eigenes Risiko erfolgt.",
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
            text: "6. Änderungen der Richtlinie",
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
            text: "Wir behalten uns das Recht vor, diese Nutzungsrichtlinie jederzeit zu ändern. Jegliche Änderungen treten sofort in Kraft, sobald die aktualisierte Richtlinie in der App veröffentlicht wird. Die fortgesetzte Nutzung der App nach der Veröffentlichung von Änderungen stellt Ihre Zustimmung zu diesen Änderungen dar.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "7. Kenntnisnahme",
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
            text: "Durch die Nutzung der App bestätigen Sie, dass Sie diese Nutzungsrichtlinien gelesen und verstanden haben und damit einverstanden sind, an sie gebunden zu sein.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "Vielen Dank, dass Sie unsere Halal Food Pro App nutzen. Wir hoffen, dass sie Ihnen dabei hilft, informierte Entscheidungen über Ihre Ernährung zu treffen.",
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