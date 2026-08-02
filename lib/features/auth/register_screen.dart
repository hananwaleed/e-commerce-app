import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_text_field.dart';
import 'package:e_commerce_app/core/widgets/primary_button_widget.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController userNameController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  late TextEditingController fullName;
  final GlobalKey<FormState> fromKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    userNameController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    fullName = TextEditingController();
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
                    "Create an account",
                    style: AppStyles.primaryHeadLinesStyle,
                  ),
                  HeightSpace(8),
                  Text(
                    "Let’s create your account.",
                    style: AppStyles.grey12MediumStyle.copyWith(fontSize: 16),
                  ),
                  HeightSpace(24),
                  Text("Full Name", style: AppStyles.black16w500Style),
                  HeightSpace(4),
                  CustomTextField(
                    hintText: "Enter your full name",
                    controller: fullName,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter your full name";
                      }
                      return null;
                    },
                  ),
                  HeightSpace(16),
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
                      if (!value.contains("h")) {
                        return "Invalid password";
                      }
                      return null;
                    },
                  ),
                  HeightSpace(16),
                  Text("Confirm Password", style: AppStyles.black16w500Style),
                  HeightSpace(4),
                  CustomTextField(
                    hintText: "Enter your Confirm password",
                    isPassword: true,
                    controller: confirmPasswordController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter your Confirm password";
                      }
                      if (!value.contains("h")) {
                        return "Invalid password";
                      }
                      return null;
                    },
                  ),
                  HeightSpace(45),
                  PrimaryButtonWidget(
                    buttonText: "Create Account",
                    onPress: () {
                      print("Button pressed");
                    },
                  ),
                  HeightSpace(100),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Already have an account?",
                        style: AppStyles.grey12MediumStyle.copyWith(fontSize: 16),
                        children: [
                          TextSpan(
                            text: " Log In",
                            style: AppStyles.black15BoldStyle,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                GoRouter.of(context).pop();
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
