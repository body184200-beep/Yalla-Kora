import 'package:flutter/material.dart';

class Info extends StatefulWidget {
  const Info({super.key});

  @override
  State<Info> createState() => _InfoState();
}

class _InfoState extends State<Info> with SingleTickerProviderStateMixin {
  String selected = "كأس العالم";

  late AnimationController _controller;
  late Animation<double> _fade;

  final Map<String, List<String>> data = {
    "كأس العالم": [
      "أول نسخة 1930 في أوروغواي",
      "الأرجنتين بطلة 2022",
      "فرنسا بطلة 2018",
      "البرازيل الأكثر تتويجًا (5 مرات)",
      "إيطاليا وألمانيا 4 مرات لكل منتخب",
      "تقام كل 4 سنوات",
      "سيتحول إلى 48 منتخب في 2026",
      "بيليه فاز 3 مرات",
      "مارادونا أسطورة 1986",
      "كأس العالم 2022 في قطر",
      "ألمانيا بطلة 2014",
      "إسبانيا بطلة 2010",
      "فرنسا بطلة 1998",
      "أكبر فوز 10-1",
      "البرازيل تشارك دائمًا",
      "فيفا المنظم",
      "كأس جول ريميه أول كأس",
      "أول هدف 1930",
      "نهائي يُشاهد عالميًا",
      "بطولة العالم الأقوى",
    ],

    "دوري أبطال أوروبا": [
      "تأسس 1955",
      "ريال مدريد الأكثر تتويجًا",
      "5 بطولات متتالية لريال مدريد قديمًا",
      "ميلان ثاني الأكثر",
      "ليفربول بطل 2019",
      "مانشستر سيتي بطل 2023",
      "بايرن بطل 2020",
      "نهائي إسطنبول 2005 تاريخي",
      "نهائي 1999 مانشستر يونايتد",
      "نهائي 2012 تشيلسي",
      "ميسي هداف تاريخي",
      "رونالدو الهداف التاريخي",
      "يويفا المنظم",
      "أفضل أندية أوروبا",
      "نظام ذهاب وإياب",
      "نهائيات أسطورية",
      "برشلونة تاريخ كبير",
      "زيدان هدف نهائي 2002",
      "منافسة قوية جدًا",
      "أقوى بطولة أندية",
    ],

    "الدوري الإنجليزي": [
      "تأسس 1992",
      "مانشستر يونايتد الأكثر تتويجًا",
      "مانشستر سيتي الأقوى الآن",
      "ليفربول بطل 2020",
      "آرسنال موسم اللاهزيمة",
      "تشيلسي بطل 2021",
      "هالاند هداف مرعب",
      "صلاح نجم ليفربول",
      "20 فريق",
      "دوري سريع جدًا",
      "ديربي مانشستر",
      "ديربي لندن",
      "كلوب وجوارديولا",
      "نيوكاسل قوي الآن",
      "توتنهام منافس",
      "هبوط وصعود",
      "جماهير ضخمة",
      "إثارة دائمة",
      "أقوى دوري",
      "مباريات مجنونة",
    ],

    "الدوري الإسباني": [
      "La Liga",
      "ريال مدريد ملك أوروبا",
      "برشلونة منافس قوي",
      "أتلتيكو مدريد دفاع قوي",
      "ميسي أسطورة",
      "رونالدو تاريخ ريال",
      "كلاسيكو العالم",
      "تشافي وإنييستا",
      "تأسس 1929",
      "كرة ممتعة",
      "تيكي تاكا",
      "إشبيلية قوي أوروبي",
      "فالنسيا تاريخي",
      "أتلتيك بلباو",
      "منافسة ثلاثية",
      "ملاعب جميلة",
      "جماهير عالمية",
      "مهارات عالية",
      "كرة هجومية",
      "إثارة مستمرة",
    ],

    "الدوري الإيطالي": [
      "Serie A",
      "يوفنتوس الأكثر تتويجًا",
      "ميلان وإنتر تاريخ",
      "نابولي بطل حديث",
      "روما فريق قوي",
      "كالتشيو تكتيكي",
      "مالديني أسطورة",
      "توتي أسطورة",
      "دفاع قوي جدًا",
      "يوفنتوس سيطرة طويلة",
      "إنتر بطل أوروبا 2010",
      "ميلان تاريخي",
      "ديربي ميلانو",
      "ديربي تورينو",
      "أتالانتا هجومي",
      "نظام 20 فريق",
      "جماهير شغوفة",
      "بطولة تكتيك",
      "نجوم كبار",
      "كرة ذكية",
    ],

    "الدوري الفرنسي": [
      "Ligue 1",
      "باريس المسيطر",
      "مبابي نجم الدوري",
      "ميسي لعب هناك",
      "نيمار لعب هناك",
      "موناكو قوي",
      "مارسيليا تاريخي",
      "ليون مدرسة مواهب",
      "تطوير شباب",
      "دوري سريع",
      "PSG الأقوى",
      "ليل بطل سابق",
      "نيس فريق جيد",
      "مواهب كثيرة",
      "منافسة متوسطة",
      "كرة هجومية",
      "نجوم شباب",
      "استكشاف مواهب",
      "دوري ممتع",
      "فرنسا مصنع نجوم",
    ],

    "دوري أبطال إفريقيا": [
      "الأهلي الأكثر تتويجًا",
      "الوداد قوي جدًا",
      "الترجي تاريخي",
      "صن داونز قوي",
      "مازيمبي بطل قديم",
      "CAF منظم البطولة",
      "سفر طويل",
      "ملاعب مختلفة",
      "جماهير ضخمة",
      "الأهلي سيد إفريقيا",
      "منافسة شرسة",
      "نهائيات قوية",
      "مناخات مختلفة",
      "كرة بدنية",
      "تاريخ طويل",
      "أندية شمال إفريقيا قوية",
      "أندية جنوب إفريقيا قوية",
      "مباريات صعبة",
      "بطولة قارية",
      "إثارة كبيرة",
    ],
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF1E293B), Color(0xFF0B1220)],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fade,
            child: Column(
              children: [
                const SizedBox(height: 15),

                const Text(
                  "Football Info ⚽",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                /// categories
                SizedBox(
                  height: 55,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: data.keys.map((e) {
                      final isSelected = selected == e;

                      return GestureDetector(
                        onTap: () => setState(() => selected = e),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            gradient: isSelected
                                ? const LinearGradient(
                              colors: [Colors.green, Colors.teal],
                            )
                                : null,
                            color: isSelected
                                ? null
                                : Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            e,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.black
                                  : Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 10),

                /// list
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: data[selected]!.length,
                    itemBuilder: (context, index) {
                      return TweenAnimationBuilder(
                        duration: const Duration(milliseconds: 300),
                        tween: Tween<double>(begin: 0.9, end: 1),
                        builder: (context, value, child) {
                          return Transform.scale(
                            scale: value,
                            child: child,
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.07),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: Text(
                            data[selected]![index],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
