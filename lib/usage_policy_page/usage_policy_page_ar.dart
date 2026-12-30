import 'package:flutter/material.dart';

class UsagePolicyPageAr extends StatelessWidget {
  const UsagePolicyPageAr({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "1. مقدمة",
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
            text: "مرحبًا بك في تطبيقنا حلال فود برو. يوفر التطبيق معلومات حول ما إذا كانت المنتجات الغذائية حلال أو حرام بناءً على الباركود الممسوح ضوئيًا أو المدخل للمنتج. باستخدام التطبيق، فإنك توافق على الامتثال والالتزام بسياسة الاستخدام التالية.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "2. قبول الشروط",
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
            text: "بالوصول إلى التطبيق أو استخدامه، فإنك توافق على الالتزام بسياسة الاستخدام هذه وجميع القوانين واللوائح المعمول بها. إذا كنت لا توافق على أي جزء من هذه السياسة، يجب عليك عدم استخدام التطبيق.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "3. مسؤوليات المستخدم",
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
                text: "- دقة المعلومات: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "يتحمل المستخدمون مسؤولية ضمان دقة المعلومات المدخلة في التطبيق. يعتمد التطبيق على البيانات المقدمة من المستخدم وقواعد البيانات الخارجية لتحديد حالة المنتجات الحلال أو الحرام.",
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
                text: "- الاستخدام المناسب: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "يجب على المستخدمين استخدام التطبيق للغرض المقصود منه فقط. يُحظر تمامًا أي إساءة استخدام أو انتهاك للتطبيق، بما في ذلك على سبيل المثال لا الحصر، إدخال معلومات خاطئة أو الدخول غير المصرح به أو تعطيل وظائف التطبيق.",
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
                text: "- الاستخدام الشخصي: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "التطبيق مخصص للاستخدام الشخصي فقط. لا يُسمح بالاستخدام التجاري أو توزيع بيانات التطبيق دون موافقة خطية مسبقة من مطوري التطبيق.",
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
            text: "4. خصوصية البيانات",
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
                text: "- المعلومات الشخصية: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "نحن لا نجمع أي معلومات شخصية من المستخدمين. يعمل التطبيق دون الحاجة إلى تسجيل المستخدم أو إدخال بيانات شخصية.",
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
                text: "- بيانات المنتجات: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "يتم الحصول على المعلومات المتعلقة بحالة المنتجات الحلال أو الحرام من قواعد البيانات الخارجية ومساهمات المستخدمين. نحن لا نضمن دقة أو اكتمال هذه المعلومات.",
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
            text: "5. حدود المسؤولية",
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
                text: "- دقة المعلومات: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "بينما نسعى جاهدين لتوفير معلومات دقيقة وحديثة، قد لا يعكس التطبيق دائمًا أحدث حالة حلال أو حرام للمنتجات. يجب على المستخدمين التحقق من المعلومات بشكل مستقل عند الشك.",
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
                text: "- أداء التطبيق: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "نحن لا نضمن خلو التطبيق من الأخطاء أو الانقطاعات أو الخروقات الأمنية. يوافق المستخدمون على أن استخدام التطبيق على مسؤوليتهم الخاصة.",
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
            text: "6. التعديلات على السياسة",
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
            text: "نحتفظ بالحق في تعديل سياسة الاستخدام هذه في أي وقت. تسري أي تغييرات فور نشر السياسة المحدثة داخل التطبيق. يشكل استمرار استخدام التطبيق بعد نشر التغييرات موافقتك على هذه التغييرات.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            text: "7. الإقرار",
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
            text: "باستخدام التطبيق، فإنك تقر بأنك قد قرأت وفهمت ووافقت على الالتزام بسياسة الاستخدام هذه.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 15),
        RichText(
          text: const TextSpan(
            text: "نشكرك على استخدام تطبيقنا حلال فود برو. نأمل أن يساعدك في اتخاذ خيارات غذائية مستنيرة.",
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