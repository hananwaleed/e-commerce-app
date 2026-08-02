import 'package:e_commerce_app/core/routing/app_routes.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_text_field.dart';
import 'package:e_commerce_app/core/widgets/primary_button_widget.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController userNameController;
  late TextEditingController passwordController;
  final GlobalKey<FormState> fromKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    userNameController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 24.h),
          child: Form(
            key: fromKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeightSpace(59),
                  Text(
                    "Login to your account",
                    style: AppStyles.primaryHeadLinesStyle,
                  ),
                  HeightSpace(8),
                  Text(
                    "It’s great to see you again.",
                    style: AppStyles.grey12MediumStyle.copyWith(fontSize: 16),
                  ),
                  HeightSpace(24),
                  Text("User Name", style: AppStyles.black16w500Style),
                  HeightSpace(4),
                  CustomTextField(
                    hintText: "Enter your User Name",
                    controller: userNameController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter Your User Name";
                      }
                      return null;
                    },
                  ),
                  HeightSpace(16),
                  Text("Password", style: AppStyles.black16w500Style),
                  HeightSpace(4),
                  CustomTextField(
                    hintText: "Enter your password",
                    isPassword: true,
                    controller: passwordController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter your password";
                      }
                      if (!value.contains("@")) {
                        return "Invalid password";
                      }
                      return null;
                    },
                  ),
                  HeightSpace(55),
                  PrimaryButtonWidget(
                    buttonText: "Sign In",
                    onPress: () {
                      GoRouter.of(context).pushNamed(AppRoutes.mainScreen);
                      print("Button pressed");
                    },
                  ),
                  HeightSpace(300),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Don’t have an account?",
                        style: AppStyles.grey12MediumStyle.copyWith(fontSize: 16),
                        children: [
                          TextSpan(
                            text: " Join",
                            style: AppStyles.black15BoldStyle,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                GoRouter.of(
                                  context,
                                ).push(AppRoutes.registerScreen);
                              },
                          ),
                        ],
                      ),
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
