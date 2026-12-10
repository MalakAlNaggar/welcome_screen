
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool isArabicSelected = true;

  // ألوان التطبيق
  static const Color primaryBlue = Color(0xFF2878D0);
  static const Color darkBlue = Color(0xFF174B83);

  // النصوص والترجمة
  Map<String, String> get texts {
    if (isArabicSelected) {
      return {
        'title': 'مرحباً بك في المختبر الافتراضي',
        'description':
        'اكتشف التجارب العلمية وتعلم من خلال محاكاة تفاعلية متطورة.',
        'start': 'ابدأ الآن',
        'footer': 'بيئة تعليمية علمية متقدمة',
      };
    } else {
      return {
        'title': 'Welcome to Virtual Science Lab',
        'description':
        'Explore scientific experiments through an interactive simulation.',
        'start': 'Get Started',
        'footer': 'An advanced learning environment',
      };
    }
  }

  // أزرار اختيار اللغة
  Widget languageOption({
    required String language,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: selected ? primaryBlue : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? primaryBlue : const Color(0xFFB8D8F5),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.language,
              size: 18,
              color: selected ? Colors.white : primaryBlue,
            ),
            const SizedBox(width: 5),
            Text(
              language,
              style: TextStyle(
                color: selected ? Colors.white : darkBlue,
                fontSize: 14,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final bool isArabic = isArabicSelected;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        // الخلفية الزرقاء الخارجية
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFC9E0FA),
              Color(0xFFA9CCF1),
              Color(0xFF8FB9E8),
            ],
          ),
        ),

        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 20,
                  ),

                  // البطاقة البيضاء
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FCFF),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF174B83)
                              .withOpacity(0.22),
                          blurRadius: 25,
                          spreadRadius: 2,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 18,
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          const SizedBox(height: 10),

                          // أزرار اختيار اللغة
                          Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: const Color(0xFFB8D8F5),
                                  width: 1.3,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  languageOption(
                                    language: 'العربية',
                                    selected: isArabicSelected,
                                    onTap: () {
                                      setState(() {
                                        isArabicSelected = true;
                                      });
                                    },
                                  ),
                                  languageOption(
                                    language: 'English',
                                    selected: !isArabicSelected,
                                    onTap: () {
                                      setState(() {
                                        isArabicSelected = false;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.025),

                          // العنوان الرئيسي
                          Text(
                            texts['title']!,
                            textAlign: TextAlign.center,
                            textDirection: isArabic
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                            style: TextStyle(
                              fontSize: isArabic ? 28 : 27,
                              fontWeight: FontWeight.w900,
                              color: darkBlue,
                              height: 1.4,
                              letterSpacing: isArabic ? 0 : 0.3,
                            ),
                          ),

                          const SizedBox(height: 12),

                          // الوصف
                          Text(
                            texts['description']!,
                            textAlign: TextAlign.center,
                            textDirection: isArabic
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF526A80),
                              height: 1.8,
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.025),

// صورة الأدوات الكيميائية
                          Image.asset(
                            'assets/images/chemistry_glassware.png',
                            width: double.infinity,
                            height: screenHeight * 0.25,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return SizedBox(
                                height: screenHeight * 0.25,
                                child: const Center(
                                  child: Icon(
                                    Icons.science_outlined,
                                    size: 110,
                                    color: Color(0xFF75A9D9),
                                  ),
                                ),
                              );
                            },
                          ),

                          SizedBox(height: screenHeight * 0.025),

                          // زر البدء
                          SizedBox(
                            width: double.infinity,
                            height: 62,
                            child: ElevatedButton(
                              onPressed: () {
                                // نضيف الانتقال للواجهة التالية لاحقاً
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryBlue,
                                foregroundColor: Colors.white,
                                elevation: 5,
                                shadowColor:
                                primaryBlue.withOpacity(0.4),
                                side: const BorderSide(
                                  color: darkBlue,
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                              child: Text(
                                texts['start']!,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          // العبارة السفلية
                          Text(
                            texts['footer']!,
                            textAlign: TextAlign.center,
                            textDirection: isArabic
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                            style: const TextStyle(
                              fontSize: 14,
                              color: darkBlue,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
