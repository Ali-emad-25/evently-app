import 'package:easy_localization/easy_localization.dart';
import 'package:evently_app/providers/theme_provider.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/size_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingPage extends StatelessWidget {
  final String imageLight;
  final String imageDark;
  final String title;
  final String description;
  final int count;
  final PageController controller;

  const OnboardingPage({
    super.key,
    required this.imageLight,
    required this.imageDark,
    required this.title,
    required this.description,
    required this.controller,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: context.height * 0.012,
        children: [
          SizedBox(height: context.height * 0.025),
          Image.asset(
            themeProvider.isDarkMode ? imageDark : imageLight,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
          Container(
            alignment: .center,
            padding: EdgeInsets.only(bottom: context.height * 0.012),
            child: SmoothPageIndicator(
              controller: controller,
              count: count,
              effect: ExpandingDotsEffect(
                activeDotColor: Theme.of(context).primaryColor,
                expansionFactor: 2.5,
                dotColor: themeProvider.isDarkMode
                    ? AppColors.whiteColor
                    : AppColors.disableColor,
                dotHeight: context.height * 0.01,
                dotWidth: context.width * 0.02,
                spacing: context.width * 0.016,
              ),
            ),
          ),
          Text(title, style: Theme.of(context).textTheme.headlineLarge).tr(),
          Text(description, style: Theme.of(context).textTheme.labelSmall).tr(),
        ],
      ),
    );
  }
}
