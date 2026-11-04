// lib/src/features/profile/presentation/pages/terms_and_conditions_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import '../../../../core/core_export.dart';
import '../controllers/app_content_controller.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppContentController());

    WidgetsBinding.instance.addPostFrameCallback(
      (_) => controller.fetchTermsCondition(),
    );

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final hasData = controller.termsCondition.value != null;

          if (controller.isTermsLoading.value && !hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: () => controller.fetchTermsCondition(),
            color: AppColors.kPrimaryColor,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverAppBar(
                  floating: true,
                  pinned: true,
                  title: Text(
                    AppStaticStrings.termsAndConditions.tr,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  centerTitle: true,
                ),
                if (!hasData && !controller.isTermsLoading.value)
                  SliverPadding(
                    padding: AppPadding.getPadding12(context),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        CustomText(
                          AppStaticStrings.termsAndConditions.tr,
                          variant: TextVariant.headlineSmall,
                          fontWeight: FontWeight.bold,
                        ),
                        space12H,
                        const CustomText(
                          "Welcome to Un4seen Syndicate. By accessing or using our mobile application and services, you agree to be bound by these Terms and Conditions and our Community Guidelines.",
                          color: AppColors.kSecondaryTextColor,
                          fontSize: 14,
                          height: 1.5,
                        ),
                        _buildUgcEulaSection(context),
                      ]),
                    ),
                  )
                else
                  SliverPadding(
                    padding: AppPadding.getPadding12(context),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        CustomText(
                          AppStaticStrings.termsAndConditions.tr,
                          variant: TextVariant.headlineSmall,
                          fontWeight: FontWeight.bold,
                        ),
                        space12H,
                        HtmlWidget(
                          controller.termsCondition.value?.content ?? '',
                          textStyle: const TextStyle(
                            color: AppColors.kSecondaryTextColor,
                            fontSize: 14,
                          ),
                        ),
                        _buildUgcEulaSection(context),
                      ]),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildUgcEulaSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 24, bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.kPrimaryDarkColor3,
        borderRadius: BorderRadius.circular(appRadius16),
        border: Border.all(
          color: AppColors.kPrimaryColor.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.shield_outlined,
                color: AppColors.kPrimaryColor,
                size: 20,
              ),
              space8W,
              const Expanded(
                child: CustomText(
                  "User-Generated Content (UGC) & Code of Conduct",
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          space12H,
          const CustomText(
            "Un4seen Syndicate strictly prohibits objectionable, offensive, abusive, defamatory, or copyright-infringing content. By using this application, you agree to our zero-tolerance policy against inappropriate content and abusive users.\n\n"
            "• Zero Tolerance Policy: Any member who posts abusive, sexually explicit, hateful, violent, or harassing material will have their content removed immediately and their account permanently suspended without refund.\n"
            "• In-App Content Reporting: Members can report any objectionable story, competition design, comment, or message at any time via the in-app 3-dot menu. Our moderation team reviews all flagged content within 24 hours.\n"
            "• User Blocking: Members can block abusive users at any time directly within the app. Blocked users' content will be immediately hidden from your view.\n"
            "• Intellectual Property: You warrant that all designs and images uploaded are original or that you have the right to share them.\n"
            "• Contact Moderation: You may reach our dedicated safety and moderation team at support@un4seenworld.com.",
            color: Colors.white70,
            fontSize: 12,
            height: 1.5,
          ),
        ],
      ),
    );
  }
}
