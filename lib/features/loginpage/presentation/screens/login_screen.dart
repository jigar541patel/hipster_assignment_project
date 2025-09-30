import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hipster_assignment_project/shared/common_widgets/custom_solid_button.dart';
import 'package:hipster_assignment_project/shared/common_widgets/custom_text_form_field.dart';
import 'package:hipster_assignment_project/shared/common_widgets/standard_text.dart';
import 'package:hipster_assignment_project/shared/utils/app_color.dart';
import 'package:hipster_assignment_project/shared/utils/routes.dart';
import 'package:lottie/lottie.dart';

import '../../../../shared/common_widgets/common_widgets.dart';
import '../../../../shared/common_widgets/custom_animated_loader.dart';
import '../../../../shared/utils/app_images.dart';
import '../../../../shared/utils/secure_storage.dart';
import '../../../../shared/utils/strings.dart';
import '../../../../shared/utils/validators.dart';
import '../providers/wire_login_providers.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with TickerProviderStateMixin {
  double currentHeight = 0;
  double currentWidth = 0;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailMobileNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    currentHeight = MediaQuery.sizeOf(context).height;
    currentWidth = MediaQuery.sizeOf(context).width;
    final authState = ref.watch(authNotifierProvider);

    // emailMobileNumberController.text = "user2@gmail.com";
    // passwordController.text = "123456";
    emailMobileNumberController.text = "eve.holt@reqres.in";
    passwordController.text = "cityslicka";

    ref.listen(authNotifierProvider, (previous, next) {
      next.whenOrNull(
        data: (user) async {
          if (user != null) {
            if (user.token != null) {
              await SecureStorage.saveData(strTokenKey, user.token!);
              context.go(Routes.homeScreen);
            } else {
              CommonWidgets.showFailToast(
                  context: context, message: user.error!);
            }
          }
        },
        error: (e, _) {
          debugPrint("Login failed: $e");

          CommonWidgets.showFailToast(
              context: context, message: "$e", title: "Login Failed");
        },
      );
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
          padding: EdgeInsets.all(currentHeight * 0.016),
          child: Stack(children: [
            Form(
                key: formKey,
                child: SingleChildScrollView(
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: currentHeight * 0.1,
                    ),
                    Lottie.asset(
                      alignment: AlignmentDirectional.center,
                      AppAssets.welcomeLogin,
                      height: currentHeight * 0.15,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(
                      height: currentHeight * 0.01,
                    ),

                    Lottie.asset(
                      alignment: AlignmentDirectional.center,
                      AppAssets.animLogin,
                      height: currentHeight * 0.15,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(height: currentHeight * 0.02),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextFormField(
                          controller: emailMobileNumberController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            return validateEmailOrPhoneNumber(
                                value!); // 👈 Use the new function here
                          },
                          hintText: enterYourEmailPhone),
                    ),
                    SizedBox(height: currentHeight * 0.01),

                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 8),
                      child: CustomTextFormField(
                          isPassword: true,
                          controller: passwordController,
                          validator: (value) {
                            return validatePassword(value!);
                          },
                          hintText: enterYourPassword),
                    ),
                    SizedBox(height: currentHeight * 0.03),
                    CustomSolidButton(
                      width: currentWidth * 0.4,
                      height: currentHeight * 0.07,
                      color: AppColor.primaryColor,
                      label: strLogin,
                      onPressed: () {
                        // if (formKey.currentState!.validate() == true) {
                        //   context.push(Routes.homeNavigation);
                        // }
                        if (formKey.currentState!.validate()) {
                          ref.read(authNotifierProvider.notifier).loginAuth(
                              emailMobileNumberController.text,
                              passwordController.text);
                        }
                        // Navigate to next page
                      },
                    ),
                    const SizedBox(height: 5),
                    const StandardText(
                      label: strForgotPassword,
                      fontSize: 12,
                      // color: AppColor.colorDarkErrorD50029,
                      fontWeight: FontWeight.w400,
                      align: TextAlign.center,
                    ),

                    SizedBox(height: currentHeight * 0.02),

                    const Row(
                      children: [
                        Expanded(child: Divider(thickness: 1)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text("or"),
                        ),
                        Expanded(child: Divider(thickness: 1)),
                      ],
                    ),
                    // const SizedBox(height: 20),
                    SizedBox(height: currentHeight * 0.02),

                    // Social Login Buttons
                    SizedBox(height: currentHeight * 0.02),
                    Align(
                        alignment: Alignment.center,
                        child: InkWell(
                            onTap: () {
                              // context.push(Routes.signup);
                            },
                            child: const StandardText(
                              label: strNewUser,
                              color: AppColor.primaryDarkColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              align: TextAlign.right,
                            ))),

                    SizedBox(height: currentHeight * 0.05),
                  ],
                ))),
            if (authState.isLoading)
              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: const Center(
                  child: CustomAnimatedLoader(
                    strTitle: strSigningYouIn,
                  ),
                ),
              )
          ])),
    );
  }
}
