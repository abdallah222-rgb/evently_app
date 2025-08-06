import 'dart:developer';

import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/core/resources/dialog_utils.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/core/widgets/custom_elevated_button.dart';
import 'package:evently/core/widgets/custom_text_button.dart';
import 'package:evently/core/widgets/language_widget.dart';
import 'package:evently/data/firebase_service/firebase_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/resources/assets_manager.dart';
import '../../../core/widgets/custom_text_form_field.dart';
import '../../../l10n/app_localizations.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  late GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController rePasswordController;
  bool passwordSecure = true;
  bool rePasswordSecure = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    rePasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.register,
          style: TextStyle(fontWeight: FontWeight.normal, fontSize: 24),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(ImagesManager.logo),
                SizedBox(height: 20.h),
                Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomTextFormField(
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return AppLocalizations.of(context)!.plz_name;
                          }
                          return null;
                        },
                        controller: nameController,
                        labelText: AppLocalizations.of(context)!.name,
                        prefixIcon: Icons.person,
                        keyboardType: TextInputType.name,
                      ),
                      SizedBox(height: 16.h),
                      CustomTextFormField(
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
                        controller: emailController,
                        labelText: AppLocalizations.of(context)!.email,
                        prefixIcon: Icons.email_rounded,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 16.h),
                      CustomTextFormField(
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
                        controller: passwordController,
                        labelText: AppLocalizations.of(context)!.password,
                        prefixIcon: Icons.lock,
                        suffixIcon:
                            passwordSecure
                                ? Icons.visibility_off
                                : Icons.visibility,
                        onPress: _passwordOnClick,
                        isSecure: passwordSecure,
                        keyboardType: TextInputType.visiblePassword,
                      ),
                      SizedBox(height: 16.h),
                      CustomTextFormField(
                        validator: (input) {
                          if (input == null || input.trim().isEmpty) {
                            return AppLocalizations.of(
                              context,
                            )!.plz_re_password;
                          }
                          if (input != passwordController.text) {
                            return AppLocalizations.of(
                              context,
                            )!.password_not_match;
                          }
                          return null;
                        },
                        controller: rePasswordController,
                        labelText: AppLocalizations.of(context)!.re_password,
                        prefixIcon: Icons.lock,
                        suffixIcon:
                            rePasswordSecure
                                ? Icons.visibility_off
                                : Icons.visibility,
                        onPress: _repasswordOnClick,
                        isSecure: rePasswordSecure,
                        keyboardType: TextInputType.visiblePassword,
                      ),
                      SizedBox(height: 16.h),
                      CustomElevatedButton(
                        title: AppLocalizations.of(context)!.create_account,
                        onPress: signUp,
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.already_have_account,
                            style: GoogleFonts.inter(
                              color: ColorsManager.blue,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          CustomTextButton(
                            alignment: Alignment.center,
                            text: AppLocalizations.of(context)!.login,
                            onPress: () {
                              Navigator.pushReplacementNamed(
                                context,
                                RoutesManager.signIn,
                              );
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),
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

  void _passwordOnClick() {
    setState(() {
      passwordSecure = !passwordSecure;
    });
  }

  void _repasswordOnClick() {
    setState(() {
      rePasswordSecure = !rePasswordSecure;
    });
  }

  void signUp() async {
    if (!formKey.currentState!.validate()) return;
    try {
      DialogUtils.showLoadingDialog(
        context,
        message: AppLocalizations.of(context)!.waiting,
      );
      await FirebaseServices.signUp(
        emailController.text,
        passwordController.text,
        nameController.text,
      );
      DialogUtils.hideDialog(context);
      DialogUtils.showMessageDialog(
        context,
        AppLocalizations.of(context)!.sign_up_successfully,
        posButton: AppLocalizations.of(context)!.go_to_sign_in,
        posAction: () {
          Navigator.pop(context);
          Navigator.pushReplacementNamed(context, RoutesManager.signIn);
        },
      );
    } on FirebaseAuthException catch (e) {
      DialogUtils.hideDialog(context);

      if (e.code == 'weak-password') {
        DialogUtils.showMessageDialog(
          context,
          AppLocalizations.of(context)!.weak_password,
          negButton: AppLocalizations.of(context)!.try_again,
          negAction: () {
            Navigator.pop(context);
          },
        );
      } else if (e.code == 'email-already-in-use') {
        DialogUtils.showMessageDialog(
          context,
          AppLocalizations.of(context)!.account_already_exists,
          negButton: AppLocalizations.of(context)!.try_again,
          negAction: () {
            Navigator.pop(context);
          },
        );
      }
    } catch (e) {
      DialogUtils.hideDialog(context);
      DialogUtils.showMessageDialog(
        context,
        e.toString(),
        negButton: AppLocalizations.of(context)!.try_again,
        negAction: () {
          Navigator.pop(context);
          log(e.toString());
        },
      );
    }
  }
}
