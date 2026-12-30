import 'package:flutter/material.dart';

class UsagePolicyPageEs extends StatelessWidget {
  const UsagePolicyPageEs({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "1. Introducción",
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
            text: "Bienvenido a nuestra aplicación Halal Food Pro. La App proporciona información sobre si los productos alimenticios son halal o haram basándose en el código de barras escaneado o introducido del producto. Al utilizar la App, usted acepta cumplir y regirse por la siguiente política de uso.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "2. Aceptación de las condiciones",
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
            text: "Al acceder o utilizar la App, usted acepta quedar vinculado por esta Política de Uso y por todas las leyes y reglamentos aplicables. Si no está de acuerdo con alguna parte de esta política, no debe utilizar la App.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "3. Responsabilidades del usuario",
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
                text: "- Exactitud de la información: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Los usuarios son responsables de garantizar la exactitud de la información introducida en la App. La aplicación se basa en los datos proporcionados por los usuarios y en bases de datos externas para determinar el estatus halal o haram de los productos.",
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
                text: "- Uso adecuado: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Los usuarios deben utilizar la aplicación únicamente para los fines previstos. Queda estrictamente prohibido cualquier uso indebido o abuso de la aplicación, incluidos, entre otros, la introducción de información falsa, el acceso no autorizado o la interrupción del funcionamiento de la aplicación.",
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
                text: "- Uso personal: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "La aplicación está destinada exclusivamente al uso personal. El uso comercial o la distribución de los datos de la App no están permitidos sin el consentimiento previo por escrito de los desarrolladores de la App.",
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
            text: "4. Privacidad de los datos",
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
                text: "- Información personal: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "No recogemos ninguna información personal de los usuarios. La App funciona sin necesidad de que el usuario se registre o introduzca datos personales.",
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
                text: "- Datos sobre productos: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "La información relativa al estatus halal o haram de los productos procede de bases de datos externas y de aportaciones de los usuarios. No garantizamos la exactitud o integridad de esta información.",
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
            text: "5. Limitación de responsabilidad",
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
                text: "- Exactitud de la información: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Aunque nos esforzamos por proporcionar información precisa y actualizada, es posible que la App no siempre refleje el estado halal o haram más actual de los productos. En caso de duda, los usuarios deberán verificar la información de forma independiente.",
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
                text: "- Funcionamiento de la aplicación: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "No garantizamos que la App esté libre de errores, interrupciones o fallos de seguridad. Los usuarios aceptan que el uso de la App es bajo su propia responsabilidad.",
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
            text: "6. Modificaciones de la Política",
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
            text: "Nos reservamos el derecho a modificar esta Política de Uso en cualquier momento. Cualquier cambio será efectivo inmediatamente después de la publicación de la política actualizada en la App. El uso continuado de la App tras la publicación de los cambios constituye su aceptación de dichos cambios.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "7. Reconocimiento",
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
            text: "Al utilizar la Aplicación, usted reconoce que ha leído, comprendido y aceptado la presente Política de Uso.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "Gracias por utilizar nuestra aplicación Halal Food Pro. Esperamos que le ayude a tomar decisiones dietéticas informadas.",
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