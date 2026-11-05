import 'package:flutter_svg/flutter_svg.dart';
import '../../../../src_export.dart';

class GiveawayPage extends StatelessWidget {
  const GiveawayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GiveawayController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: [
            SvgPicture.asset(
              AppIcons.reward,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.kPrimaryColor,
                BlendMode.srcIn,
              ),
            ),
            space8W,
            Flexible(
              child: CustomText(
                AppStaticStrings.winEveryWeekTitle.tr,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                maxLines: 2,
              ),
            ),
          ],
        ),
        actions: [
          // ButtonTapWidget(
          //   onTap: () => context.push(AppRoutes.competitionRules),
          //   child: Container(
          //     margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          //     decoration: BoxDecoration(
          //       color: AppColors.kPrimaryColor.withValues(alpha: 0.12),
          //       borderRadius: BorderRadius.circular(20),
          //       border: Border.all(
          //         color: AppColors.kPrimaryColor.withValues(alpha: 0.4),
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
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => controller.fetchPageData(),
        child: Obx(() {
          // 1. Loading State
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = controller.pageData.value;

          return CustomScrollView(
            // AlwaysScrollableScrollPhysics is key to making RefreshIndicator work
            // even when there is no content.
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // 2. Empty State (handled as a sliver)
              if (data == null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.card_giftcard_outlined,
                            size: 64,
                            color: AppColors.kPrimaryColor.withValues(
                              alpha: .5,
                            ),
                          ),
                          space12H,
                          CustomText(
                            "There is no running giveaway".tr,
                            variant: TextVariant.bodyMedium,
                            color: AppColors.kTextColor,
                          ),
                          space16H,
                          ButtonTapWidget(
                            onTap: () =>
                                context.push(AppRoutes.competitionRules),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.kPrimaryColor.withValues(
                                  alpha: 0.1,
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
                                    'View Giveaway & Competition Rules',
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
                  ),
                )
              else ...[
                // 3. Main Content
                SliverPadding(
                  padding: AppPadding.getPadding12H(context),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // space12H,
                      CustomText(
                        AppStaticStrings.newPrizeEveryWeek.tr,
                        color: AppColors.kSecondaryTextColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        AppStaticStrings.drawnFridays.tr,
                        color: AppColors.kSecondaryTextColor,
                        fontSize: 11,
                      ),
                      space8H,
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.kPrimaryColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: CustomText(
                              "Week ${data.currentWeekly?.weekNumber ?? 18} of 52",
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          // GestureDetector(
                          //   onTap: () =>
                          //       context.push(AppRoutes.competitionRules),
                          //   child: const Row(
                          //     mainAxisSize: MainAxisSize.min,
                          //     children: [
                          //       Icon(
                          //         Icons.gavel_outlined,
                          //         color: AppColors.kPrimaryColor,
                          //         size: 14,
                          //       ),
                          //       SizedBox(width: 4),
                          //       CustomText(
                          //         "Rules & Terms",
                          //         color: AppColors.kPrimaryColor,
                          //         fontSize: 12,
                          //         fontWeight: FontWeight.bold,
                          //         decoration: TextDecoration.underline,
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                      space12H,

                      // Permanent Rules Banner
                      _buildRulesBanner(context),
                      space12H,

                      // Weekly Prize Card
                      if (data.currentWeekly != null) ...[
                        WeeklyPrizeCardWidget(giveaway: data.currentWeekly!),
                        space16H,
                      ],

                      // Major Giveaway Card
                      if (data.majorGiveaways.isNotEmpty) ...[
                        MajorGiveawayCardWidget(
                          giveaway: data.majorGiveaways.first,
                        ),
                        space24H,
                      ],

                      // Coming Up Header
                      CustomText(
                        AppStaticStrings.giveawaysComingUp.tr,
                        variant: TextVariant.titleLarge,
                        fontWeight: FontWeight.bold,
                      ),
                      space12H,
                    ]),
                  ),
                ),

                // 4. Dynamic Upcoming List
                SliverPadding(
                  padding: AppPadding.getPadding12H(context),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = data.upcoming[index];
                      return UpcomingGiveawayTileWidget(
                        title: item.title,
                        week: "Week ${item.weekNumber}",
                        price: "\$${item.valueInNzd}.00nzd",
                      );
                    }, childCount: data.upcoming.length),
                  ),
                ),

                // 5. Permanent Rules Footer & Apple Statement
                SliverPadding(
                  padding: AppPadding.getPadding12H(context),
                  sliver: SliverToBoxAdapter(child: _buildRulesFooter(context)),
                ),

                // 6. Bottom Spacing
                const SliverToBoxAdapter(child: SizedBox(height: 40)),
              ],
            ],
          );
        }),
      ),
    );
  }

  Widget _buildRulesBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F7FF),
        borderRadius: BorderRadius.circular(appRadius),
        border: Border.all(
          color: AppColors.kPrimaryColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.verified_user_outlined,
            color: AppColors.kPrimaryDarkColor,
            size: 20,
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "Official Giveaway Rules & Apple Disclaimer",
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: AppColors.kTextColor,
                ),
                SizedBox(height: 2),
                CustomText(
                  "Apple Inc. is not a sponsor. No purchase necessary.",
                  fontSize: 10,
                  color: AppColors.kSecondaryTextColor,
                ),
              ],
            ),
          ),
          ButtonTapWidget(
            onTap: () => context.push(AppRoutes.competitionRules),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.kPrimaryColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(
                    "Rules",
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
    );
  }

  Widget _buildRulesFooter(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.kPrimaryDarkColor3,
        borderRadius: BorderRadius.circular(appRadius16),
        border: Border.all(
          color: AppColors.kPrimaryColor.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.gavel_outlined,
                color: AppColors.kPrimaryColor,
                size: 18,
              ),
              space8W,
              const Expanded(
                child: CustomText(
                  "Giveaway & Competition Rules",
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              ButtonTapWidget(
                onTap: () => context.push(AppRoutes.competitionRules),
                child: const CustomText(
                  "Read Full Rules >",
                  color: AppColors.kPrimaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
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
}
