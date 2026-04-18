import 'dart:async';
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> with SingleTickerProviderStateMixin {
  int currentQuestion = 0;
  int score = 0;
  int selectedIndex = -1;
  bool answered = false;

  int timeLeft = 10;
  Timer? timer;

  late AnimationController _controller;
  late Animation<double> _fade;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "مين كسب كأس العالم 2010؟",
      "answers": ["هولندا", "إسبانيا", "ألمانيا", "إيطاليا"],
      "correct": 1,
    },
    {
      "question": "مين كسب كأس العالم 2014؟",
      "answers": ["الأرجنتين", "البرازيل", "ألمانيا", "فرنسا"],
      "correct": 2,
    },
    {
      "question": "مين أكتر لاعب سجل أهداف دولية؟",
      "answers": ["ميسي", "رونالدو", "بيليه", "مارادونا"],
      "correct": 1,
    },
    {
      "question": "نادي ليفربول من أي مدينة؟",
      "answers": ["لندن", "ليفربول", "مانشستر", "ليدز"],
      "correct": 1,
    },
    {
      "question": "مين مدرب مانشستر سيتي؟",
      "answers": ["مورينيو", "بيب جوارديولا", "أنشيلوتي", "كلوب"],
      "correct": 1,
    },
    {
      "question": "كم مرة كسب الأهلي دوري أبطال أفريقيا تقريباً؟",
      "answers": ["5", "7", "11", "15"],
      "correct": 2,
    },
    {
      "question": "مين هداف الدوري الإنجليزي 2023؟",
      "answers": ["هالاند", "صلاح", "كين", "سون"],
      "correct": 0,
    },
    {
      "question": "مين أفضل لاعب في كأس العالم 2022؟",
      "answers": ["مبابي", "ميسي", "مودريتش", "نيمار"],
      "correct": 1,
    },
    {
      "question": "نادي ريال مدريد من أي مدينة؟",
      "answers": ["برشلونة", "مدريد", "فالنسيا", "إشبيلية"],
      "correct": 1,
    },
    {
      "question": "مين أكتر نادي كسب الدوري الإنجليزي؟",
      "answers": ["ليفربول", "مانشستر يونايتد", "تشيلسي", "آرسنال"],
      "correct": 1,
    },
    {
      "question": "مين كسب كأس الأمم الإفريقية 2019؟",
      "answers": ["مصر", "الجزائر", "السنغال", "نيجيريا"],
      "correct": 1,
    },
    {
      "question": "مين أفضل حارس في تاريخ مصر؟",
      "answers": ["الشناوي", "الحضري", "إكرامي", "جنش"],
      "correct": 1,
    },
    {
      "question": "كم مدة مباراة كرة القدم؟",
      "answers": ["60 دقيقة", "90 دقيقة", "120 دقيقة", "80 دقيقة"],
      "correct": 1,
    },
    {
      "question": "مين نادي باريس سان جيرمان من أي دولة؟",
      "answers": ["إيطاليا", "فرنسا", "إسبانيا", "ألمانيا"],
      "correct": 1,
    },
    {
      "question": "مين اللاعب اللي اسمه الظاهرة؟",
      "answers": ["ميسي", "رونالدو البرازيلي", "رونالدو", "نيمار"],
      "correct": 1,
    },
    {
      "question": "مين كسب دوري أبطال أوروبا 2023؟",
      "answers": ["ريال مدريد", "مان سيتي", "إنتر", "بايرن"],
      "correct": 1,
    },
    {
      "question": "مين أكتر لاعب خد Ballon d'Or؟",
      "answers": ["رونالدو", "ميسي", "كرويف", "رونالدينيو"],
      "correct": 1,
    },
    {
      "question": "كم عدد الحكام في المباراة؟",
      "answers": ["1", "2", "3", "4"],
      "correct": 3,
    },
    {
      "question": "مين النادي اللي بيلعب فيه نيمار؟",
      "answers": ["برشلونة", "الهلال", "سانتوس", "ريال مدريد"],
      "correct": 1,
    },
    {
      "question": "مين كسب كأس العالم 2006؟",
      "answers": ["فرنسا", "إيطاليا", "ألمانيا", "البرازيل"],
      "correct": 1,
    },
  ];
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    startTimer();
  }

  void startTimer() {
    timeLeft = 10;
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timeLeft == 0) {
        t.cancel();
        nextQuestion();
      } else {
        setState(() => timeLeft--);
      }
    });
  }

  void checkAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedIndex = index;
      answered = true;
    });

    if (index == questions[currentQuestion]["correct"]) {
      score++;
    }

    Future.delayed(const Duration(milliseconds: 700), nextQuestion);
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedIndex = -1;
        answered = false;
      });
      startTimer();
    } else {
      timer?.cancel();
      showResult();
    }
  }

  void showResult() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        title: const Text(
          "🎉 النتيجة",
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          "Score: $score / ${questions.length}",
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                currentQuestion = 0;
                score = 0;
                selectedIndex = -1;
                answered = false;
              });
              startTimer();
            },
            child: const Text(
              "إعادة",
              style: TextStyle(color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[currentQuestion];
    double progress = (currentQuestion + 1) / questions.length;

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
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Quiz ⚽",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "⏱ $timeLeft",
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white10,
                    valueColor:
                    const AlwaysStoppedAnimation(Colors.greenAccent),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Score: $score",
                    style: const TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(20),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      q["question"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Expanded(
                    child: ListView.builder(
                      itemCount: q["answers"].length,
                      itemBuilder: (context, index) {
                        bool isCorrect = index == q["correct"];
                        bool isSelected = index == selectedIndex;

                        Color color = Colors.white10;

                        if (answered) {
                          if (isCorrect) {
                            color = Colors.green;
                          } else if (isSelected) {
                            color = Colors.red;
                          }
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ElevatedButton(
                            onPressed: () => checkAnswer(index),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: color,
                              foregroundColor: Colors.white,
                              padding:
                              const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Text(q["answers"][index]),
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
      ),
    );
  }
}