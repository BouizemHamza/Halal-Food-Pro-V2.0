import 'package:flutter/material.dart';

class AboutPageEs extends StatelessWidget {
  const AboutPageEs({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "Bienvenido a Halal Food Pro, la herramienta perfecta para todo musulmán que desee consumir alimentos halal.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            text: "Gracias a una avanzada tecnología de escaneado de códigos de barras, nuestra aplicación puede determinar si los productos alimenticios cumplen o no las estrictas normas islámicas.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text(
            "¿Cómo funciona?",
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
                text: "- Escanee el código de barras: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Basta con apuntar con la cámara del teléfono al código de barras de cualquier producto alimentario y la aplicación lo escaneará automáticamente.",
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
                text: "- Analiza los ingredientes: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "La aplicación utiliza una amplia base de datos para analizar los ingredientes y verificar que su origen y procesamiento se ajustan a la ley islámica.",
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
                text: "- Resultados instantáneos: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Obtenga resultados instantáneos que muestran si un producto es halal o haram.",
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
            "Funciones adicionales",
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
                text: "- Actualizaciones periódicas: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Nuestra base de datos se actualiza periódicamente para garantizar su precisión y calidad.",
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
                text: "- Interfaz fácil de usar: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "La app está diseñada para que sea fácil de usar para todas las edades.",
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
            "¿Por qué Halal Food Pro?",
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
            text: "Con Halal Food Pro, confianza y seguridad en cada bocado. Le ayudamos a vivir de acuerdo con sus valores con facilidad, donde puede estar seguro de que su comida se adhiere a los requisitos de su religión.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            text: "Únase ahora a la comunidad Halal Food Pro y experimente una forma más sencilla y segura de comprobar los alimentos halal esté donde esté.",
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