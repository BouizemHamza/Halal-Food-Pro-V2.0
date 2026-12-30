import 'package:flutter/material.dart';

class AboutPageAr extends StatelessWidget {
  const AboutPageAr({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "مرحبًا بكم في تطبيق حلال فود برو، الأداة المثالية لكل مسلم يحرص على تناول الأطعمة الحلال.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            text: "بواسطة تقنية مسح الباركود المتقدمة، يمكن لتطبيقنا تحديد ما إذا كانت المنتجات الغذائية تلتزم بالمعايير الإسلامية الصارمة أم لا.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text(
            "كيف يعمل؟",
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
                text: "- مسح الباركود: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "قم ببساطة بتوجيه كاميرا هاتفك إلى باركود أي منتج غذائي، وسيقوم التطبيق تلقائيًا بمسحه ضوئيًا.",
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
                text: "- تحليل المكونات: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "يستخدم التطبيق قاعدة بيانات موسعة لتحليل المكونات والتحقق من مصادرها ومعالجتها وفقًا للشريعة الإسلامية.",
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
                text: "- نتائج فورية: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "احصل على نتائج فورية تُبين إذا كان المنتج حلالًا أو حرامًا.",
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
            "ميزات إضافية",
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
                text: "- تحديثات دورية: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "قاعدة بياناتنا تُحدث بانتظام لضمان الدقة والجودة.",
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
                text: "- واجهة سهلة الاستخدام: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "تم تصميم التطبيق ليكون سهل الاستخدام لجميع الأعمار.",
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
            "لماذا حلال فود برو؟",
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
            text: "مع حلال فود برو، الثقة والطمأنينة في كل لقمة. نحن نساعدك على العيش وفقًا لقيمك بسهولة ويسر، حيث يمكنك التأكد من التزام غذائك بمتطلبات دينك.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            text: "انضم إلى مجتمع حلال فود برو الآن وجرّب طريقة أبسط وأكثر أمانًا لتحقق من الأطعمة الحلال أينما كنت!",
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