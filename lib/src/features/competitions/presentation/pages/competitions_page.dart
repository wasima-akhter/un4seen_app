import 'package:un4seen/src/src_export.dart';

class CompetitionsPage extends StatelessWidget {
  const CompetitionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CompetitionsController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          spacing: 8,
          children: [
            const Icon(Icons.emoji_events, color: AppColors.kPrimaryColor),
            RichText(
              text: TextSpan(
                text: "${AppStaticStrings.competitionsTitle.tr}\n",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: AppColors.kTextColor,
                ),
                children: [
                  TextSpan(
                    text: AppStaticStrings.designUploadVoteWin.tr,
                    style: const TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 12,
                      color: AppColors.kTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          // ButtonTapWidget(
          //   onTap: () => context.push(AppRoutes.competitionRules),
          //   child: Container(
          //     margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          //     decoration: BoxDecoration(
          //       color: AppColors.kPrimaryColor.withValues(alpha: 0.15),
          //       borderRadius: BorderRadius.circular(20),
          //       border: Border.all(
          //         color: AppColors.kPrimaryColor.withValues(alpha: 0.5),
          //       ),
          //     ),
          //     child: const Row(
          //       mainAxisSize: MainAxisSize.min,
          //       children: [
          //         Icon(
          //           Icons.gavel_outlined,
          //           size: 14,
          //           color: AppColors.kPrimaryColor,
          //         ),
          //         SizedBox(width: 4),
          //         CustomText(
          //           'Rules',
          //           fontSize: 12,
          //           fontWeight: FontWeight.bold,
          //           color: AppColors.kPrimaryColor,
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
          ButtonTapWidget(
            onTap: () {
              if (Get.isRegistered<NavigationController>()) {
                Get.find<NavigationController>().changeIndex(0);
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(AppIcons.logo, height: 38),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () {
          return controller.fetchAllCompetitions();
        },
        child: SingleChildScrollView(
          padding: AppPadding.getPadding12H(context),

          child: Obx(() {
            if (controller.isCompLoading.value) {
              return _buildShimmer(context);
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Permanent Competition Rules & Apple Disclaimer Banner ──
                _buildPermanentRulesBanner(context),
                space12H,

                // Active Competitions
                if (controller.activeComps.isNotEmpty) ...[
                  CustomText(
                    AppStaticStrings.activeCompetitions.tr,
                    variant: TextVariant.titleLarge,
                    fontWeight: FontWeight.bold,
                    color: AppColors.kTextColor,
                    fontSize: 20,
                  ),
                  space4H,
                  ...controller.activeComps.map(
                    (comp) => CompetitionCardWidget(model: comp),
                  ),
                ],

                // Upcoming Competitions
                if (controller.upcomingComps.isNotEmpty) ...[
                  space8H,
                  CustomText(
                    AppStaticStrings.upcomingCompetitions.tr,
                    variant: TextVariant.titleLarge,
                    fontWeight: FontWeight.bold,
                    color: AppColors.kTextColor,
                    fontSize: 20,
                  ),
                  space4H,
                  ...controller.upcomingComps.map(
                    (comp) => CompetitionCardWidget(model: comp),
                  ),
                ],

                // Ended Competitions
                if (controller.endedComps.isNotEmpty) ...[
                  space8H,
                  CustomText(
                    AppStaticStrings.endedCompetitions.tr,
                    variant: TextVariant.titleLarge,
                    fontWeight: FontWeight.bold,
                    color: AppColors.kTextColor,
                    fontSize: 20,
                  ),
                  space4H,
                  ...controller.endedComps.map(
                    (comp) => CompetitionCardWidget(model: comp),
                  ),
                ],

                // Empty state
                if (controller.activeComps.isEmpty &&
                    controller.upcomingComps.isEmpty &&
                    controller.endedComps.isEmpty) ...[
                  const SizedBox(height: 60),
                  Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.emoji_events_outlined,
                          size: 64,
                          color: AppColors.kPrimaryColor.withValues(alpha: .5),
                        ),
                        space8H,
                        const CustomText(
                          'No competitions available',
                          color: AppColors.kSecondaryTextColor,
                        ),
                        space16H,
                        ButtonTapWidget(
                          onTap: () => context.push(AppRoutes.competitionRules),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.kPrimaryColor.withValues(
                                alpha: 0.12,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.kPrimaryColor,
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.gavel_outlined,
                                  size: 14,
                                  color: AppColors.kPrimaryColor,
                                ),
                                SizedBox(width: 6),
                                CustomText(
                                  'View Official Competition Rules',
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.kPrimaryColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                space8H,
                const HowItWorksWidget(),
                space8H,

                // Permanent Bottom Rules Link
                ButtonTapWidget(
                  onTap: () => context.push(AppRoutes.competitionRules),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.kPrimaryDarkColor3,
                      borderRadius: BorderRadius.circular(appRadius16),
                      border: Border.all(
                        color: AppColors.kPrimaryColor.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.rule_folder_outlined,
                          color: AppColors.kPrimaryColor,
                          size: 18,
                        ),
                        space8W,
                        CustomText(
                          AppStaticStrings.competitionRules.tr,
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                        space4W,
                        const Icon(
                          Icons.chevron_right,
                          color: Colors.white70,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
                space16H,
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildPermanentRulesBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.kPrimaryDarkColor3,
        borderRadius: BorderRadius.circular(appRadius16),
        border: Border.all(
          color: AppColors.kPrimaryColor.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.kPrimaryColor.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.verified_user_outlined,
                  color: AppColors.kPrimaryColor,
                  size: 18,
                ),
              ),
              space8W,
              const Expanded(
                child: CustomText(
                  "Official Competition Rules",
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
              ButtonTapWidget(
                onTap: () => context.push(AppRoutes.competitionRules),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.kPrimaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomText(
                        "View Rules",
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                      Icon(Icons.chevron_right, size: 14, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ],
          ),
          space8H,
          CustomText(
            "\"Apple Inc. is not a sponsor of, and is not involved in any way with, any competitions, giveaways, prize draws or sweepstakes offered through the Un4seen Syndicate app.\"",
            fontSize: 11,

            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              fontStyle: FontStyle.italic,
              height: 1.4,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmer(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(3, (i) => _buildShimmerCard()),
      ),
    );
  }

  Widget _buildShimmerCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: AppColors.kPrimaryDarkColor2,
        borderRadius: BorderRadius.circular(appRadius16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.kPrimaryDarkColor3,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(appRadius16),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 16,
                  width: 200,
                  color: AppColors.kPrimaryDarkColor3,
                  margin: const EdgeInsets.only(bottom: 8),
                ),
                Container(
                  height: 12,
                  width: 280,
                  color: AppColors.kPrimaryDarkColor3,
                  margin: const EdgeInsets.only(bottom: 6),
                ),
                Container(
                  height: 12,
                  width: 240,
                  color: AppColors.kPrimaryDarkColor3,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
