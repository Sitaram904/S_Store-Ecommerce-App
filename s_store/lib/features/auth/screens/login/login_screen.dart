import 'package:flutter/material.dart';
import 'package:s_store/common/styles/spacing_style.dart.dart';
import 'package:s_store/common/widgets/login_signup/form_divider.dart';
import 'package:s_store/common/widgets/login_signup/tsocial_buttons.dart';
import 'package:s_store/features/auth/screens/login/widgets/tform.dart';
import 'package:s_store/features/auth/screens/login/widgets/theader.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              THeader(isDark: isDark),
              SizedBox(height: TSizes.spaceBtwSections),
              TForm(),
              // divider
              FormDivider(content: TTexts.torSignInWith),

              SizedBox(height: TSizes.spaceBtwItems / 2),

              // footer
              IconFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
