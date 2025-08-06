import 'package:evently/core/resources/dialog_utils.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/data/firebase_service/firebase_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/resources/assets_manager.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../core/widgets/custom_divider.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text_button.dart';
import '../../../core/widgets/custom_text_form_field.dart';
import '../../../core/widgets/language_widget.dart';
import '../../../core/widgets/login_goole_widget.dart';
import '../../../l10n/app_localizations.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  late TextEditingController passwordController;
  late TextEditingController emailController;
  bool secure = true;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    passwordController = TextEditingController();
    emailController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(ImagesManager.logo),
                SizedBox(height: 30.h),
                Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomTextFormField(
                        controller: emailController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return AppLocalizations.of(context)!.plz_email;
                          }
                          if (!RegExp(
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                          ).hasMatch(value)) {
                            return AppLocalizations.of(context)!.invalid_email;
                          }
                          return null;
                        },
                        labelText: AppLocalizations.of(context)!.email,
                        prefixIcon: Icons.email_rounded,
                      ),

                      SizedBox(height: 10.h),

                      CustomTextFormField(
                        controller: passwordController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return AppLocalizations.of(context)!.plz_password;
                          }
                          if (value.trim().length < 6) {
                            return AppLocalizations.of(
                              context,
                            )!.password_must_be_more_than_6_letters;
                          }
                          return null;
                        },

                        isSecure: secure,
                        labelText: AppLocalizations.of(context)!.password,
                        prefixIcon: Icons.lock,
                        suffixIcon:
                            secure ? Icons.visibility_off : Icons.visibility,
                        onPress: _onClickObsecure,
                      ),
                      SizedBox(height: 4.h),

                      CustomTextButton(
                        alignment: Alignment.centerRight,
                        text: AppLocalizations.of(context)!.forget_password,
                        onPress: () {
                          Navigator.pushNamed(
                            context,
                            RoutesManager.resetPassword,
                          );
                        },
                      ),
                      SizedBox(height: 10.h),

                      CustomElevatedButton(
                        title: AppLocalizations.of(context)!.login,
                        onPress: signIn,
                      ),

                      SizedBox(height: 20.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.dont_have_account,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: ColorsManager.blue,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          CustomTextButton(
                            alignment: Alignment.center,
                            text: AppLocalizations.of(context)!.create_account,
                            onPress: () {
                              Navigator.pushReplacementNamed(
                                context,
                                RoutesManager.signUp,
                              );
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 14.h),
                      CustomDivider(),
                      SizedBox(height: 20.h),
                      LoginGooleWidget(
                        title: AppLocalizations.of(context)!.login_with_google,
                        onTap: () {
                          signInWithGoogle();
                        },
                      ),
                      SizedBox(height: 20.h),
                      LanguageWidget(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onClickObsecure() {
    setState(() {
      secure = !secure;
    });
  }

  void signIn() async {
    if (!formKey.currentState!.validate()) return;
    try {
      DialogUtils.showLoadingDialog(context);
      await FirebaseServices.signIn(
        emailController.text,
        passwordController.text,
      );
      DialogUtils.hideDialog(context);
      DialogUtils.showMessageDialog(
        context,
        AppLocalizations.of(context)!.logged_in_successfully,
        posButton: AppLocalizations.of(context)!.ok,
        posAction: () {
          Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
        },
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-credential') {
        DialogUtils.hideDialog(context);

        DialogUtils.showMessageDialog(
          context,
          AppLocalizations.of(context)!.wrong_email_or_password,
          posButton: AppLocalizations.of(context)!.try_again,
          posAction: () {
            Navigator.pop(context);
          },
        );
      }
    }
  }

  void signInWithGoogle() async {
    try {
      DialogUtils.showLoadingDialog(context);

      await FirebaseServices.loginWithGoogle();
      DialogUtils.hideDialog(context);
      DialogUtils.showMessageDialog(
        context,
        AppLocalizations.of(context)!.logged_in_successfully,
        posButton: AppLocalizations.of(context)!.ok,
        posAction: () {
          Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
        },
      );
    } catch (e) {
      DialogUtils.hideDialog(context);
      DialogUtils.showMessageDialog(
        context,
        AppLocalizations.of(context)!.something_went_wrong,
        posButton: AppLocalizations.of(context)!.try_again,
        posAction: () {
          Navigator.pop(context);
        },
      );
    }
  }
}
