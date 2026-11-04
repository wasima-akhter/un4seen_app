import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/core_export.dart';

class CompetitionRulesPage extends StatelessWidget {
  const CompetitionRulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: CustomText(
          AppStaticStrings.competitionRules.tr,
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: AppColors.kTextColor,
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.kTextColor),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: AppPadding.getPadding16(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── APPLE DISCLAIMER CARD (REQUIRED BY APPLE) ───
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F7FF),
                borderRadius: BorderRadius.circular(appRadius16),
                border: Border.all(color: AppColors.kPrimaryColor, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.kPrimaryColor.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.kPrimaryColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.verified_user_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      space12W,
                      const Expanded(
                        child: CustomText(
                          "Apple Inc. Disclaimer",
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.kPrimaryDarkColor,
                        ),
                      ),
                    ],
                  ),
                  space12H,
                  const CustomText(
                    "\"Apple Inc. is not a sponsor of, and is not involved in any way with, any competitions, giveaways, prize draws or sweepstakes offered through the Un4seen Syndicate app.\"",
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: AppColors.kTextColor,
                  ),
                ],
              ),
            ),
            space16H,

            // ─── NO PURCHASE NECESSARY BADGE ───
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.kPrimaryDarkColor3,
                borderRadius: BorderRadius.circular(appRadius),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.kPrimaryColor, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomText(
                      "NO PURCHASE NECESSARY TO ENTER OR WIN. A purchase or paid membership does not increase your chances of winning.",
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            space24H,

            // ─── FULL OFFICIAL RULES SECTIONS ───
            _buildSection(
              number: "1",
              title: "Promoter & Developer Sponsorship",
              content:
                  "All competitions, giveaways, contests, and prize draws offered through the Un4seen Syndicate mobile application are exclusively organized, operated, and sponsored by Un4seen Ltd (\"Un4seen\" / \"Promoter\"), based in New Zealand. Apple Inc. is not a sponsor, co-sponsor, or involved in any manner with any contests or prize promotions conducted within this app.",
            ),

            _buildSection(
              number: "2",
              title: "Free Alternative Method of Entry (AMOE)",
              content:
                  "No purchase, payment, or subscription is required to participate in or win any competition, giveaway, or sweepstakes.\n\n"
                  "• Automatic Member Entry: Active Syndicate members are automatically entered into eligible weekly and major prize draws during their active membership period.\n"
                  "• Free Entry Method: Any eligible individual who is not a paid member may enter any active giveaway, sweepstakes, or design competition for free by submitting an online AMOE request form through our website or by sending a written entry with their full name, email address, phone number, and the specific draw name to: Un4seen Ltd, Attn: Syndicate Promotions, New Zealand (or via email to support@un4seenworld.com). Each valid free entry receives an equal opportunity to win as an active member entry.",
            ),

            _buildSection(
              number: "3",
              title: "Eligibility Requirements",
              content:
                  "Competitions and giveaways are open to legal residents of New Zealand (and other jurisdictions where permitted by local laws) who are 18 years of age or older at the date of entry, or minors who have obtained verifiable parental or legal guardian consent.\n\n"
                  "Employees, contractors, directors, and immediate family members of Un4seen Ltd and its affiliated entities are ineligible to win. All competitions are void where prohibited, taxed, or restricted by law.",
            ),

            _buildSection(
              number: "4",
              title: "Competition Types & Mechanics",
              content:
                  "Un4seen Syndicate conducts multiple promotional formats:\n\n"
                  "• Weekly Syndicate Giveaways: Routine weekly prize draws conducted across the 52 weeks of the year (drawn Fridays at 7:30 PM NZST).\n"
                  "• Major Prize Draws: Periodic large-scale promotions (e.g. motorcycles, custom riding packages) running over announced multi-week or multi-month intervals.\n"
                  "• Design & Community Competitions: Skill and creativity contests where entrants submit dirt bike graphics kit designs. Entries are subject to community voting and/or Un4seen design team adjudication.",
            ),

            _buildSection(
              number: "5",
              title: "Winner Selection & Random Draws",
              content:
                  "• Sweepstakes & Giveaways: Winners are selected entirely at random from all valid entries received prior to the scheduled draw deadline using a verified computerized random selection method.\n"
                  "• Design Competitions: Finalists are ranked based on valid community votes within the app, with the final winning kit chosen based on creative criteria by the Un4seen judging panel. Artificial vote manipulation, botting, or multiple fake accounts will result in immediate disqualification.",
            ),

            _buildSection(
              number: "6",
              title: "Prizes, Valuation & Delivery Conditions",
              content:
                  "• Prizes and their approximate retail values (RRP in NZD) are clearly stated on each competition listing.\n"
                  "• Prizes must be accepted as awarded and cannot be transferred, substituted, or redeemed for cash.\n"
                  "• Unless expressly stated otherwise in a specific competition card, winners may be responsible for applicable shipping, handling, or local duty charges (as indicated in the competition details).",
            ),

            _buildSection(
              number: "7",
              title: "Winner Notification & Claim Period",
              content:
                  "Potential winners will be notified through their registered account email address and in-app notification within 48 hours of the draw.\n\n"
                  "Winners must respond to the notification, confirm eligibility, and provide required shipping details within fourteen (14) calendar days of initial contact. If a winner fails to respond within this timeframe, is found ineligible, or declines the prize, Un4seen reserves the right to select an alternate winner through a secondary random draw.",
            ),

            _buildSection(
              number: "8",
              title: "User-Generated Content & Intellectual Property",
              content:
                  "Entrants submitting custom graphics, photos, stories, or designs confirm and warrant that their submission is original artwork created by them, does not violate any third-party copyright, trademark, or privacy rights, and does not contain objectionable or offensive material.\n\n"
                  "By submitting, entrants grant Un4seen Ltd a non-exclusive, royalty-free, perpetual license to display, promote, and manufacture the design in connection with the competition and the Syndicate platform.",
            ),

            _buildSection(
              number: "9",
              title: "General Conditions & Limitation of Liability",
              content:
                  "Un4seen Ltd reserves the right to cancel, suspend, or modify any promotion if fraud, technical malfunctions, or unforeseen circumstances compromise the fairness or integrity of the competition.\n\n"
                  "By participating, entrants release and hold harmless Un4seen Ltd, Apple Inc., and their respective officers, directors, and employees from any claims, liability, injury, or loss arising directly or indirectly from participation or prize acceptance.",
            ),

            _buildSection(
              number: "10",
              title: "Apple Non-Sponsorship Statement",
              content:
                  "Apple Inc. is not a sponsor of, and is not involved in any way with, any competitions, giveaways, prize draws or sweepstakes offered through the Un4seen Syndicate app.",
            ),

            _buildSection(
              number: "11",
              title: "Official Contact & Inquiries",
              content:
                  "For questions regarding competition rules, winner verification, or free alternative entry inquiries, please contact:\n\n"
                  "Un4seen Ltd (Syndicate Competitions)\n"
                  "Email: support@un4seenworld.com\n"
                  "Website: https://un4seenworld.com",
            ),
            space24H,

            // Bottom timestamp & acknowledgment
            Center(
              child: Text(
                "Official Rules Effective: November 2026\nUn4seen Syndicate © All Rights Reserved.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.kSecondaryTextColor.withValues(alpha: 0.7),
                  fontSize: 11,
                ),
              ),
            ),
            space24H,
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String number,
    required String title,
    required String content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(appRadius16),
        border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.kPrimaryColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              space12W,
              Expanded(
                child: CustomText(
                  title,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: AppColors.kTextColor,
                ),
              ),
            ],
          ),
          space12H,
          CustomText(
            content,
            fontSize: 13,
            color: AppColors.kSecondaryTextColor,
             
          ),
        ],
      ),
    );
  }
}

