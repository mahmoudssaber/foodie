import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meals_app/main.dart';
import '../../Res_LayOut/LayOutCubit/Cubit.dart';
import '../../Res_LayOut/LayOutCubit/States.dart';

class UpdatePass extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  var oldPassController = TextEditingController();
  var newPassController = TextEditingController();
  var confirmPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      builder: (BuildContext context, HomeStates state) {
        var cubit = HomeCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text('Change Password'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Old Password Field
                  TextFormField(
                    controller: oldPassController,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: cubit.isPass,
                    decoration: InputDecoration(
                      labelText: 'Old Password',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
                      suffixIcon: IconButton(
                        onPressed: () {
                          cubit.ChangePasswordVisibility();
                        },
                        icon: Icon(cubit.suffix),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter your old password";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10.0),

                  // New Password Field
                  TextFormField(
                    controller: newPassController,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: cubit.isPass,
                    decoration: InputDecoration(
                      labelText: 'New Password',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
                      suffixIcon: IconButton(
                        onPressed: () {
                          cubit.ChangePasswordVisibility();
                        },
                        icon: Icon(cubit.suffix),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter a new password";
                      } else if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10.0),

                  // Confirm New Password Field
                  TextFormField(
                    controller: confirmPassController,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: cubit.isPass,
                    decoration: InputDecoration(
                      labelText: 'Confirm New Password',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
                      suffixIcon: IconButton(
                        onPressed: () {
                          cubit.ChangePasswordVisibility();
                        },
                        icon: Icon(cubit.suffix),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Confirm your new password";
                      } else if (value != newPassController.text) {
                        return "Passwords do not match";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20.0),

                  // Update Password Button
                  Container(
                    width: double.infinity,
                    height: 50.0,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Check if old password is correct
                          if (saved_password!= oldPassController.text) {
                            Flushbar(
                              padding: EdgeInsets.all(15.0),
                              backgroundColor: Colors.red.withOpacity(.7),
                              icon: Icon(Icons.error_outline, color: Colors.white),
                              margin: EdgeInsets.all(10.0),
                              message: "Old password is incorrect",
                              duration: Duration(seconds: 2),
                              flushbarPosition: FlushbarPosition.TOP,
                              borderRadius: BorderRadius.circular(20.0),
                            )..show(context);
                          } else {
                            // Update Password
                            cubit.UpdateData(
                              name: cubit.userData!.data!.name!,
                              email: cubit.userData!.data!.email!,
                              phone: cubit.userData!.data!.phone!,
                              password: newPassController.text,
                            );
                          }
                        }
                      },
                      child: Text(
                        'Update Password',
                        style: TextStyle(color: Colors.white, fontSize: 16.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      listener: (BuildContext context, HomeStates state) {
        if (state is ShopSuccessUpdateState) {
          if (state.userData.status) {
            Flushbar(
              padding: EdgeInsets.all(15.0),
              backgroundColor: Colors.green.withOpacity(.7),
              icon: Icon(Icons.check_circle_outline, color: Colors.white),
              margin: EdgeInsets.all(10.0),
              message: '${state.userData.message}',
              duration: Duration(seconds: 2),
              flushbarPosition: FlushbarPosition.TOP,
              borderRadius: BorderRadius.circular(20.0),
            )..show(context);

            print(state.userData.message);
            HomeCubit.get(context).GetUserData();
          } else {
            print(state.userData.message);

            Flushbar(
              padding: EdgeInsets.all(15.0),
              backgroundColor: Colors.red.withOpacity(.7),
              icon: Icon(Icons.error_outline, color: Colors.white),
              margin: EdgeInsets.all(10.0),
              message: '${state.userData.message}',
              duration: Duration(seconds: 2),
              flushbarPosition: FlushbarPosition.TOP,
              borderRadius: BorderRadius.circular(20.0),
            )..show(context);
          }
        }
      },
    );
  }
}
