import 'package:flutter/material.dart';

class ExplanationPageAr extends StatelessWidget {
  const ExplanationPageAr({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "الأطعمة الحلال ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D5C2D),
                ),
              ),
              const TextSpan(
                text: "هي الأطعمة التي تلتزم بالقواعد الغذائية الإسلامية وفقًا للشريعة. إليك بعض الخصائص الأساسية للأطعمة الحلال:",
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
                text: "1. اللحوم: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "يجب أن تأتي من حيوان ذبح وفقًا للمنهج الإسلامي، حيث يتم ذكر اسم الله عند الذبح، ويتم قطع الحلقوم والمريء والأوردة الرئيسية للحيوان بطريقة سريعة وبأقل قدر من الألم.",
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
                text: "2. المأكولات البحرية: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "عادةً ما تكون المأكولات البحرية حلالاً ويمكن تناولها بدون قيود خاصة.",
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
                text: "3. الخالي من الكحول: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "الأطعمة يجب ألا تحتوي على الكحول أو المكونات المستخلصة من الكحول.",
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
                text: "4. عدم وجود مواد محرمة: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "يجب ألا تحتوي الأطعمة على أي مواد محرمة أخرى مثل دم، أو لحم الخنزير ومشتقاته، أو الحيوانات آكلة الجيف.",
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
                text: "5. إضافات ومكونات: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "ينبغي أن تكون جميع المكونات الإضافية (مثل المواد الحافظة، والنكهات، والملونات) مما يتوافق مع القوانين الإسلامية.",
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
            text: "الأطعمة التي تلتزم بهذه المعايير تعتبر حلالاً ومناسبة لاستهلاك المسلمين.",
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
                text: "الأطعمة الحرام ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8E2418),
                ),
              ),
              TextSpan(
                text: "هي تلك الأطعمة التي تُعتبر محظورة بموجب الشريعة الإسلامية. هنا بعض من أهم الأمثلة على الأطعمة الحرام:",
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
                text: "1. لحم الخنزير ومشتقاته: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "يُعد لحم الخنزير وجميع مشتقاته محرمة بشكل صارم في الإسلام.",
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
                text: "2. الحيوانات الميتة: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "الحيوانات التي ماتت من دون ذبح شرعي أو طريقة ذبح لا تتفق مع الشريعة الإسلامية.",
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
                text: "3. الدم ومشتقاته: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "يُحظر تناول الدم بجميع أشكاله، بما في ذلك الدم المتخثر.",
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
                text: "4. الحيوانات البرية المفترسة والطيور ذات المخالب: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "مثل الأسود، النمور، الصقور، والنسور.",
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
                text: "5. الكحول ومشروبات الكحولية: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "تناول الكحول واستخدامه في الطهي محرم كذلك.",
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
                text: "6. الأطعمة الملوثة بأي من المواد المحرمة: ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "إذا تلوث طعام حلال بمواد حرام، فإنه يصبح حرامًا أيضًا.",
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
            text: "هذه الأطعمة والمشروبات يجب تجنبها بموجب القوانين الغذائية الإسلامية.",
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
                text: "الأطعمة المشبوهة ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7A4D00),
                ),
              ),
              const TextSpan(
                text: "هي تلك الأطعمة التي لا يمكن تحديد أصلها بوضوح أو وجود إختلافات في تقييمها.",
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
            text: "يمكنكم إلقاء نظرة على المكونات المشبوهة، وفي هذه الحالة يقرر كل مستخدم وضعه الشخصي أمامهم.",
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