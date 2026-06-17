import 'package:another_flushbar/flushbar.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../Models/MealsModel.dart';
import '../Res_LayOut/LayOutCubit/Cubit.dart';
import '../Res_LayOut/LayOutCubit/States.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      builder: (BuildContext context, HomeStates state) {
        var cubit = HomeCubit.get(context);

        return ConditionalBuilder(
          condition: cubit.favMeals!.isNotEmpty,
          builder: (BuildContext context) {
            return Column(
              children: [
                Expanded(
                  child: ListView.separated(
                      physics: BouncingScrollPhysics(),
                      itemBuilder: (context, index) =>
                          BuildItem(cubit, cubit.favMeals![index]!),
                      separatorBuilder: (context, index) => SizedBox(
                            height: 0.0,
                          ),
                      itemCount: cubit.favMeals!.length),
                ),
              ],
            );
          },
          fallback: (BuildContext context) {
            return Center(
                child: Image(
              image: AssetImage("images/cart.png"),
              width: 300.0,
              height: 300.0,
            ));
          },
        );
      },
      listener: (BuildContext context, HomeStates state) {
        if (state is DeleteFromCartState) {
          Flushbar(
            padding: EdgeInsets.all(30.0),
            backgroundColor: Colors.red.withOpacity(.5),
            icon: Icon(
              Icons.close_rounded,
              color: Colors.white,
            ),
            margin: EdgeInsets.only(top: 30.0, right: 10.0, left: 10.0),
            message: 'Deleted Successfully',
            duration: Duration(seconds: 2),
            flushbarPosition: FlushbarPosition.TOP,
            borderRadius: BorderRadius.circular(20.0),
            barBlur: 15,
            dismissDirection: FlushbarDismissDirection.HORIZONTAL,
          )..show(context);
        }
      },
    );
  }
}

Widget BuildItem(HomeCubit cubit, MealsData mealData) => Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 120.0,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0), color: Colors.white),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipOval(
                      child: Image(
                          image: NetworkImage('${mealData.strMealThumb}'))),
                  SizedBox(
                    width: 10.0,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 8.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${mealData.strMeal}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              SizedBox(
                                width: 15.0,
                              ),
                            ],
                          ),
                        ),

                        SizedBox(
                          height: 30.0,
                        ),

                        //
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      cubit.addToFav(mealData);
                    },
                    child: Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(.5),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.favorite,
                          color: cubit.searchMealInFavourits(mealData)
                              ? Colors.red[400]
                              : Colors.grey[400],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
