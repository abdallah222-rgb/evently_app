import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/resources/assets_manager.dart';
import 'package:evently/core/resources/dialog_utils.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/core/widgets/custom_elevated_button.dart';
import 'package:evently/core/widgets/custom_text_form_field.dart';
import 'package:evently/data/firebase_service/firebase_service.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final resetPassword = FirebaseServices();
  final TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.reset_password),
        ),
        body: Padding(
          padding: REdgeInsets.all(16.0),
          child: ListView(
            children: [
              SizedBox(height: 20.h),
              Image.asset(ImagesManager.resetPassword),
              SizedBox(height: 50.h),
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
                labelText: AppLocalizations.of(context)!.email,
                prefixIcon: Icons.email,
                controller: emailController,
              ),
              SizedBox(height: 12.h),

              CustomElevatedButton(
                title: AppLocalizations.of(context)!.reset_password,
                onPress: () {
                  forgetPassword();
                  setState(() {});
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> checkIfEmailExists(String email) async {
    final result =
        await FirebaseFirestore.instance
            .collection('users')
            .where('email', isEqualTo: email)
            .limit(1)
            .get();

    return result.docs.isNotEmpty;
  }

  Future forgetPassword() async {
    if (!formKey.currentState!.validate()) return;

    try {
      DialogUtils.showLoadingDialog(context);
      final exists = await checkIfEmailExists(emailController.text.trim());

      if (!exists) {
        DialogUtils.hideDialog(context);
        DialogUtils.showMessageDialog(
          context,
          AppLocalizations.of(context)!.email_not_found,
          posButton: AppLocalizations.of(context)!.ok,
          posAction: () {
            Navigator.pop(context);
          },
        );
        return;
      }
      DialogUtils.hideDialog(context);
      DialogUtils.showLoadingDialog(context);
      await FirebaseServices.resetPassword(emailController.text.trim());
      DialogUtils.hideDialog(context);
      DialogUtils.showMessageDialog(
        context,
        "Password reset link sent \n check your email",
        posButton: AppLocalizations.of(context)!.ok,
        posAction: () {
          Navigator.pushReplacementNamed(context, RoutesManager.signIn);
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
    } catch (e) {
      DialogUtils.hideDialog(context);
      DialogUtils.showMessageDialog(context, e.toString());
    }
  }
}
