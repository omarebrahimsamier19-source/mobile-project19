import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:final_ieee/theme/app_theme.dart';
import 'package:final_ieee/screens/login.dart';

class DataModel {
  String imageUrl;
  String title;
  String description;

  DataModel({
    required this.imageUrl,
    required this.title,
    required this.description,
  });
}

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {

  PageController controller = PageController();

  List<DataModel> data = [
    DataModel(
      imageUrl: 'assets/images/Frame.png',
      title: 'Now reading books will be easier',
      description:
      'Discover New worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.',
    ),
    DataModel(
      imageUrl: 'assets/images/Frame (1).png',
      title: 'Your Bookish Soulmate Awaits',
      description:
      'Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.',
    ),
    DataModel(
      imageUrl: 'assets/images/Frame (2).png',
      title: 'Start Your Adventure',
      description:
      'Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Lets go!',
    ),
  ];

  int currentindex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
        children: [

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40.0),
            child: Align(
              alignment: Alignment.topLeft,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                },
                child: const Text(
                  "Skip",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),

          SizedBox(
            height: 300,
            child: PageView.builder(
              controller: controller,
              onPageChanged: (value) {
                setState(() {
                  currentindex = value;
                });
              },
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return Image.asset(item.imageUrl);
              },
            ),
          ),

          const SizedBox(height: 20),

          DotsIndicator(
            dotsCount: data.length,
            position: currentindex.toDouble(),
            decorator: DotsDecorator(
              size: const Size.square(9.0),
              activeSize: const Size(18.0, 9.0),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 56),
            child: Text(
              data[currentindex].title,
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60.0),
            child: Text(
              data[currentindex].description,
              textAlign: TextAlign.center,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () async {
                  if (currentindex == data.length - 1) {

                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('seenOnboarding', true);

                    if (!context.mounted) return;
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );

                  } else {
                    controller.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeIn,
                    );
                  }
                },
                child: Text(
                  currentindex == data.length - 1
                      ? "Get Started"
                      : "Continue",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      )),
    );
  }
}
