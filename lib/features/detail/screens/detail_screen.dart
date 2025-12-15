import 'package:flutter/material.dart';
import 'package:take_exam/core/colors/app_colors.dart';
import 'package:take_exam/core/gen/assets.gen.dart';
import 'package:take_exam/core/widgets/app_button.dart';
import 'package:take_exam/features/detail/widgets/ingredent_widget.dart';
import 'package:take_exam/features/detail/widgets/size_widget.dart';
import 'package:take_exam/features/search/model/restaurant_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailScreen extends StatefulWidget {
  final Restaurant restaurant;
  const DetailScreen({super.key, required this.restaurant});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Details",
          style: GoogleFonts.sen(fontSize: 17, fontWeight: FontWeight.w400),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(32),
                child: CachedNetworkImage(
                  imageUrl: widget.restaurant.image,
                  height: 184,
                  width: double.infinity,
                ),
              ),
              Chip(label: Text(widget.restaurant.name)),
              SizedBox(height: 15),
              Text(
                "Pizza Calzone European",
                style: GoogleFonts.sen(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Prosciutto e funghi is a pizza variety that is topped with tomato sauce.",
                style: GoogleFonts.sen(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 22),
              Row(
                children: [
                  Row(children: [Text(widget.restaurant.price)]),
                  Spacer(),
                  Text(widget.restaurant.time),
                ],
              ),
              Row(
                children: [
                  Text(
                    "SIZE:",
                    style: GoogleFonts.sen(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(width: 16),
                  SizeWidget(size: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: SizeWidget(size: 14),
                  ),
                  SizeWidget(size: 18),
                ],
              ),
              SizedBox(height: 37),
              Text(
                "INGREDENTS",
                style: GoogleFonts.sen(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IngredentsWidgets(icons: Assets.icons.first,),
                  IngredentsWidgets(icons: Assets.icons.second,),
                  IngredentsWidgets(icons: Assets.icons.four,),
                  IngredentsWidgets(icons: Assets.icons.fifth,),
                  IngredentsWidgets(icons: Assets.icons.first,),
                ],
              ),
              Container(
                height: 184,
                decoration: BoxDecoration(color: AppColors.lightbackground),
                child: Column(
                  children: [
                    Row(children: [
                      
                    ],),
                    Spacer(),
                    AppButtonWidget(onPressed: () {}, text: "ADD TO CARD"),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
