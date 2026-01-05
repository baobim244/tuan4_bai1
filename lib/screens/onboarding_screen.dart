import 'package:flutter/material.dart';
import '../models/onboarding_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;
  final PageController _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Nút Skip
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () => _controller.jumpToPage(contents.length - 1),
                child: const Text("skip",
                    style: TextStyle(color: Colors.blue, fontSize: 16)),
              ),
            ),

            // PageView nội dung
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: contents.length,
                onPageChanged: (index) => setState(() => currentIndex = index),
                itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(contents[i].image, height: 260),
                        const SizedBox(height: 30),
                        Text(contents[i].title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 15),
                        Text(contents[i].description,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: Colors.black54,
                                fontSize: 14,
                                height: 1.5)),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indicator (Dấu chấm)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  contents.length,
                  (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 8,
                        width: currentIndex == index ? 24 : 8,
                        margin: const EdgeInsets.only(right: 5),
                        decoration: BoxDecoration(
                            color: currentIndex == index
                                ? Colors.blue
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10)),
                      )),
            ),

            // Khu vực nút bấm (SỬA LỖI TẠI ĐÂY)
            Padding(
              padding: const EdgeInsets.all(30),
              child: Row(
                children: [
                  // Nút Back quay về trang đầu
                  if (currentIndex > 0)
                    GestureDetector(
                      onTap: () => _controller.animateToPage(0,
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.fastOutSlowIn),
                      child: Container(
                        height: 55,
                        width: 55,
                        margin: const EdgeInsets.only(right: 15),
                        decoration: const BoxDecoration(
                            color: Colors.blue, shape: BoxShape.circle),
                        child: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 28),
                      ),
                    ),

                  // Nút Next (Lệnh chuyển trang)
                  Expanded(
                    child: SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          if (currentIndex == contents.length - 1) {
                            // Xử lý khi ấn Get Started
                          } else {
                            // LỆNH CHUYỂN TRANG:
                            _controller.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.ease);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20))),
                        child: Text(
                            currentIndex == contents.length - 1
                                ? "Get Started"
                                : "Next",
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
