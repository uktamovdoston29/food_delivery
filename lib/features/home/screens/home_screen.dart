import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:take_exam/core/colors/app_colors.dart';
import 'package:take_exam/core/gen/assets.gen.dart';
import 'package:take_exam/core/widgets/app_text_field.dart';
import 'package:take_exam/features/detail/screens/detail_screen.dart';
import 'package:take_exam/features/home/cubit/home_cubit.dart';
import 'package:take_exam/features/home/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/svg.dart';
import 'package:take_exam/features/search/screens/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 24),
          child: CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.lightsky,
            child: SvgPicture.asset(Assets.icons.menu),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "DELIVER TO",
              style: GoogleFonts.sen(
                fontSize: 12,
                color: AppColors.orange,
                fontWeight: FontWeight.w700,
              ),
            ),
            Row(
              children: [
                Text(
                  "Halal Lab office",
                  style: GoogleFonts.sen(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: CircleAvatar(
              radius: 24,
              child: SvgPicture.asset(Assets.icons.notification),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Hey Halal, Good Afternoon!",
                style: GoogleFonts.sen(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            AuthInputWidget(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SearchScreen();
                    },
                  ),
                );
              },
              hinText: "Search dishes, restaurants",
              prefixIcon: Icon(Icons.search),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Text(
                        "All Categories",
                        style: GoogleFonts.sen(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Text(
                            "See All",
                            style: GoogleFonts.sen(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Icon(Icons.chevron_right),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 28),
                  BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      if (state is HomeLoadingState) {
                        return Center(
                          child: CircleAvatar(
                            child: CupertinoActivityIndicator(
                              color: Colors.white,
                            ),
                          ),
                        );
                      } else if (state is HomeErrorState) {
                        return Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(state.errorText),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.refresh),
                              ),
                            ],
                          ),
                        );
                      } else if (state is HomeSuccessState) {
                        return Column(
                          children: [
                            SizedBox(
                              height: 160,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,

                                itemCount:
                                    state.reastaurantModel.restaurant.length,
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    child: Card(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          right: 14,
                                        ),
                                        child: Container(
                                          width: 147,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      15,
                                                    ),
                                                child: CachedNetworkImage(
                                                  imageUrl: state
                                                      .reastaurantModel
                                                      .restaurant[index]
                                                      .image,
                                                  height: 100,
                                                  width: 122,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              Text(
                                                state
                                                    .reastaurantModel
                                                    .restaurant[index]
                                                    .name,
                                                style: GoogleFonts.sen(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                    ),
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      "Avarage",
                                                      style: GoogleFonts.sen(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                    Spacer(),
                                                    Text(
                                                      state
                                                          .reastaurantModel
                                                          .restaurant[index]
                                                          .price,
                                                      style: GoogleFonts.sen(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: 32),
                            Row(
                              children: [
                                Text(
                                  "Open Restaurants",
                                  style: GoogleFonts.sen(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Spacer(),
                                Row(
                                  children: [
                                    Text(
                                      "See All",
                                      style: GoogleFonts.sen(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Icon(Icons.chevron_right),
                                  ],
                                ),
                              ],
                            ),
                            ListView.builder(
                              scrollDirection: Axis.vertical,
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount:
                                  state.reastaurantModel.restaurant.length,
                              itemBuilder: (context, index) {
                                final restaurant =
                                    state.reastaurantModel.restaurant[index];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return DetailScreen(
                                            restaurant: restaurant,
                                          );
                                        },
                                      ),
                                    );
                                  },
                                  child: Card(
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: 14),
                                      child: Container(
                                        width: 327,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadiusGeometry.circular(
                                                    15,
                                                  ),
                                              child: CachedNetworkImage(
                                                imageUrl: state
                                                    .reastaurantModel
                                                    .restaurant[index]
                                                    .image,
                                                height: 137,
                                                width: 327,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            SizedBox(height: 8),
                                            Text(
                                              state
                                                  .reastaurantModel
                                                  .restaurant[index]
                                                  .name,
                                              style: GoogleFonts.sen(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                  ),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    "Avarage",
                                                    style: GoogleFonts.sen(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  Spacer(),
                                                  Text(
                                                    state
                                                        .reastaurantModel
                                                        .restaurant[index]
                                                        .price,
                                                    style: GoogleFonts.sen(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        );
                      } else if (state is HomeLoadingState) {
                        return Center(
                          child: CircleAvatar(
                            child: CupertinoActivityIndicator(
                              color: Colors.white,
                            ),
                          ),
                        );
                      } else {
                        return SizedBox();
                      }
                    },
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
