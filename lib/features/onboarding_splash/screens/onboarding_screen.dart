import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:take_exam/core/colors/app_colors.dart';
import 'package:take_exam/features/auth/screens/log_in_screen.dart';
import 'package:take_exam/features/onboarding_splash/cubit/onboard_cubit.dart';
import 'package:take_exam/features/onboarding_splash/cubit/onboard_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<OnboardCubit, OnboardState>(
        builder: (context, state) {
          if (state is! OnboardSuccessState) {
            return SizedBox();
          }

          final currentIndex = state.currentindex;
          final data = OnboardSuccessState.source;

          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 100),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    scrollDirection: Axis.horizontal,
                    itemCount: data.length,
                    onPageChanged: (index) {
                      context.read<OnboardCubit>().changeIndex(index);
                    },
                    itemBuilder: (context, index) {
                      final item = data[index];
                      return Column(
                        children: [
                          SizedBox(height: 5),
                          CachedNetworkImage(
                            imageUrl: item['picture'],
                            width: 240,
                            height: 292,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 40),
                          Text(
                            data[currentIndex]['title'],
                            textAlign: TextAlign.center,
                            style: GoogleFonts.sen(
                              color: AppColors.dark,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 18),
                          Text(
                            item['description'],
                            textAlign: TextAlign.center,
                            style: GoogleFonts.sen(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: AppColors.dark,
                            ),
                          ),
                          SizedBox(height: 40),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              data.length,
                              (i) => Container(
                                margin: EdgeInsets.symmetric(horizontal: 4),
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: currentIndex == i
                                      ? AppColors.orange
                                      : AppColors.lightorange,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 30),
                          InkWell(
                            onTap: () {
                              if (currentIndex < data.length - 1) {
                                _pageController.nextPage(
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                                context.read<OnboardCubit>().nextPage();
                              } else {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return LogInScreen();
                                    },
                                  ),
                                );
                              }
                            },
                            child: Container(
                              height: 62,
                              width: 327,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: AppColors.orange,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                currentIndex == data.length - 1
                                    ? "GET STARTED"
                                    : "NEXT",
                                style: GoogleFonts.sen(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return LogInScreen();
                                  },
                                ),
                              );
                            },
                            child: Text(
                              "Skip",
                              style: GoogleFonts.sen(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
