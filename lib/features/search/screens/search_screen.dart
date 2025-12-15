import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:take_exam/core/colors/app_colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:take_exam/core/gen/assets.gen.dart';
import 'package:take_exam/features/search/cubit/search_cubit.dart';
import 'package:take_exam/features/search/cubit/search_state.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Search"),
        actions: [
          CircleAvatar(
            radius: 45 / 2,
            child: SvgPicture.asset(Assets.icons.notification),
          ),
        ],
        leading: CircleAvatar(
          radius: 45 / 2,
          backgroundColor: AppColors.lightsky,
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.chevron_left, color: AppColors.black,),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              CupertinoTextField(
                onChanged: (value) {
                  context.read<SearchCubit>().search(value);
                },
              ),
              SizedBox(height: 40),
              BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoadingState) {
                    return Center(
                      child: CircleAvatar(
                        child: CupertinoActivityIndicator(color: Colors.white),
                      ),
                    );
                  } else if (state is SearchErrorState) {
                    return Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(state.errorText),
                          IconButton(onPressed: () {}, icon: Icon(Icons.refresh)),
                        ],
                      ),
                    );
                  } else if (state is SearchSuccessState) {
                    return ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: state.reastaurantModel.restaurant.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: CachedNetworkImage(
                              imageUrl:
                                  state.reastaurantModel.restaurant[index].image,
                              height: 57,
                              width: 61,
                              fit: BoxFit.cover,
                            ),
                            title: Text(
                              state.reastaurantModel.restaurant[index].name,
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is SearchedLoadingState) {
                    return Center(
                      child: CircleAvatar(
                        child: CupertinoActivityIndicator(color: Colors.white),
                      ),
                    );
                  } else if (state is SearchedFinishedState) {
                    return ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: state.reastaurantModel.restaurant.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: CachedNetworkImage(
                              imageUrl:
                                  state.reastaurantModel.restaurant[index].image,
                              height: 57,
                              width: 61,
                              fit: BoxFit.cover,
                            ),
                            title: Text(
                              state.reastaurantModel.restaurant[index].name,
                            ),
                          ),
                        );
                      },
                    );
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
