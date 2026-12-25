import 'package:easy_localization/easy_localization.dart';
import 'package:evently_app/providers/theme_provider.dart';
import 'package:evently_app/ui/home/add_screen/widgets/app_bar_custom.dart';
import 'package:evently_app/ui/login/widgets/text_field_widget.dart';
import 'package:evently_app/ui/onboarding/widgets/main_btn.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/dialog_utils.dart';
import 'package:evently_app/utils/size_utils.dart';
import 'package:evently_app/utils/toast_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBarCustom(text: 'forget_screen_title'),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: context.width * 0.043),
        child: Column(
          children: [
            SizedBox(height: context.height * 0.012),
            Image.asset(
              themeProvider.isDarkMode
                  ? AppAssets.forgetImageDark
                  : AppAssets.forgetImage,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
            SizedBox(height: context.height * 0.03),
            Form(
              key: formKey,
              child: TextFieldWidget(
                controller: emailController,
                prefixIcon: Image.asset(AppAssets.emailIcon),
                hintText: 'Enter your email',
                textInputType: TextInputType.emailAddress,
                validator: (text) {
                  if (text == null || text.trim().isEmpty) {
                    return 'Please enter email.';
                  }

                  final emailValid = RegExp(
                    r"^[a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                  ).hasMatch(text.trim());

                  if (!emailValid) {
                    return 'Please enter valid email';
                  }

                  return null;
                },
              ),
            ),
            SizedBox(height: context.height * 0.02),
            MainBtn(
              text: 'reset_password'.tr(),
              onPressed: () {
                resetPassword(context);
              },
            ),
            SizedBox(height: context.height * 0.02),
          ],
        ),
      ),
    );
  }

  void resetPassword(BuildContext context) async {
    if (formKey.currentState?.validate() != true) return;

    try {
      DialogUtils.showLoading(context: context, text: 'loading...');

      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );

      DialogUtils.hideLoading(context: context);

      ToastUtils.showToast(
        text: 'reset_email_sent',
        backgroundColor: Theme.of(context).primaryColor,
      );

      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      DialogUtils.hideLoading(context: context);

      String message;

      switch (e.code) {
        case 'user-not-found':
          message = 'no_user_found';
          break;
        case 'invalid-email':
          message = 'invalid_email';
          break;
        case 'too-many-requests':
          message = 'too_many_requests';
          break;
        default:
          message = 'something_went_wrong';
      }

      ToastUtils.showToast(text: message, backgroundColor: AppColors.redColor);
    } catch (e) {
      DialogUtils.hideLoading(context: context);

      ToastUtils.showToast(
        text: 'something_went_wrong',
        backgroundColor: AppColors.redColor,
      );
    }
  }
}
