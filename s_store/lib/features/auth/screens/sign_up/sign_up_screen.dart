import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/login_signup/form_divider.dart';
import 'package:s_store/common/widgets/login_signup/tsocial_buttons.dart';
import 'package:s_store/features/auth/screens/sign_up/widgets/sign_up_form_screen.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    
    return Scaffold(
      appBar: AppBar(title: Text('')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(TSizes.defaultSpace),
          child: Column(
            spacing: TSizes.spaceBtwSections,
            children: [
              //Title
              Text(
                TTexts.signupScreenTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              //form
              TSignUpForm(isDark: isDark),

             

              // divider or signup
              FormDivider(content: TTexts.torSignInWith),

              // social icons  footer
              IconFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
