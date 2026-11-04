
### 1. Direct Answer: Do You Need a New Build or Can You Resubmit?

> **A new build (with an incremented build number) IS STRICTLY REQUIRED.**
> 
> * **Why?** Issues 1 & 2 (Age Rating: UGC = Yes, Contests = Frequent) are configured via web in App Store Connect. However, **Issue 3 (Competition Rules & Apple Disclaimer inside the app)** requires in-app UI and navigation changes. If you resubmit the existing build, Apple reviewers will test the old binary, find that the competition rules and non-sponsorship statements are missing, and reject it again.

---

### 2. Changes Implemented in the Codebase

All requested in-app fixes and preventive Apple Guideline enhancements have been implemented and verified with zero analyzer errors:

#### A. Dedicated Official Competition Rules Screen
* **Created [`CompetitionRulesPage`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/competitions/presentation/pages/competition_rules_page.dart)**:
  * **Apple Non-Sponsorship Card (Verbatim statement required by Apple)**:
    > *"Apple Inc. is not a sponsor of, and is not involved in any way with, any competitions, giveaways, prize draws or sweepstakes offered through the Un4seen Syndicate app."*
  * **Complete Official Rules**:
    1. **Developer Sponsorship**: Declares Un4seen Ltd as the sole sponsor/promoter.
    2. **No Purchase Necessary & Free Method of Entry (AMOE)**: Explains automatic entry for active Syndicate members alongside a free entry route (online / mail-in) with equal winning chances (satisfying Apple Guideline 5.3 & sweepstakes regulations).
    3. **Eligibility**: 18+ age limit, New Zealand / legal jurisdictions.
    4. **Promotion Types**: Weekly Syndicate Giveaways (drawn Fridays at 7:30 PM NZST), Major Annual Draws, and Custom Graphics Kit Design Competitions.
    5. **Winner Selection & Random Draws**: Computerized random draws for sweepstakes; community voting & team review for design contests with anti-bot/fraud provisions.
    6. **Prizes & Delivery Terms**: RRP values stated in NZD, non-transferability, disclosure that winners cover shipping where indicated.
    7. **Notification & Claim Period**: 48-hour notification via email/in-app, 14-day claim window.
    8. **User-Generated Content (UGC) & IP**: Originality warranty and license to Un4seen Ltd.
    9. **Limitation of Liability**: Standard legal protection releases.
    10. **Official Contact Information**: `support@un4seenworld.com`.
* **Registered route** [`AppRoutes.competitionRules`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/core/routes/app_routes.dart#L32) in [`AppRouter`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/core/routes/app_router.dart#L200-L204).

#### B. Permanent Access Points Across the App (Accessible at All Times)
* **Competitions Tab ([`CompetitionsPage`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/competitions/presentation/pages/competitions_page.dart))**:
  * Added a permanent **"Rules" badge** in the `AppBar`.
  * Added a prominent **Official Competition Rules & Apple Disclaimer banner** at the top of the feed.
  * Added a **"View Official Competition Rules" button inside the empty state** so the rules remain accessible even when no competitions are running.
  * Added a permanent bottom action tile below the *How It Works* section.
* **Competition Card ([`CompetitionCardWidget`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/competitions/presentation/widgets/competition_card_widget.dart#L180-L199))**:
  * Added a direct **"Rules & Terms" link** right next to the entry close date.
* **Point-of-Entry Submission ([`SubmitDesignDialog`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/competitions/presentation/widgets/submit_design_dialog.dart#L187-L215))**:
  * Added disclosure and link: *"By submitting, you agree to the Official Competition Rules. Apple Inc. is not a sponsor of, and is not involved in any way with, any competitions or prize draws."*
* **Giveaway Tab ([`GiveawayPage`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/giveaway/presentation/pages/giveaway_page.dart))**:
  * Added a permanent **"Rules" button** in the `AppBar`.
  * Added a **Giveaway Rules & Apple Disclaimer banner** above the prize cards.
  * Added a rules button in the empty state (*"There is no running giveaway"*).
  * Added a permanent **Giveaway & Competition Rules footer** with the Apple non-sponsorship statement at the bottom of the upcoming list.
* **Settings Tab ([`SettingsPage`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/profile/presentation/pages/settings_page.dart#L166-L173))**:
  * Added **"Official Competition Rules"** alongside *Terms and Conditions* and *Privacy Policy*.

#### C. Pre-emptive Guideline 1.2 Fixes (User-Generated Content Safety)
*Changing Age Rating to "User-Generated Content = YES" triggers Apple's Guideline 1.2 review requirements (reporting, blocking, zero-tolerance EULA).*
* **Created [`UgcModerationHelper`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/core/utils/ugc_moderation_helper.dart)**:
  * In-app **Report Dialog** with standard categories (*Inappropriate Content, Bullying/Harassment, Spam, Copyright, Other*), submitting to `/channels/report` with a 24-hour review commitment.
  * In-app **Block User Dialog** with confirmation warning.
* **Local Block Storage ([`LocalStorageService`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/core/services/local_storage_service.dart#L33-L44))**:
  * Persists blocked user IDs and instantly hides their submissions.
* **Wired Reporting & Blocking into**:
  * **Competition Entries** ([`EntriesGalleryPage`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/competitions/presentation/pages/entries_gallery_page.dart#L90-L149)): 3-dot menu on each design entry.
  * **Stories Viewer** ([`StoryFullPage`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/stories/presentation/pages/story_full_page.dart#L278-L345)): 3-dot menu on all third-party stories.
  * **Member Profiles** ([`MemberDetailsPage`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/bike_profiles/presentation/pages/member_details_page.dart#L36-L92)): 3-dot menu in the AppBar.
  * **Controllers** ([`CompetitionsController`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/competitions/presentation/controllers/competitions_controller.dart#L62-L68) & [`StoryController`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/stories/presentation/controllers/story_controller.dart#L123-L131)): Filters out blocked users automatically.
* **Community Standards & EULA Clause ([`TermsAndConditionsPage`](file:///Users/dayshiftuser/Documents/moury_flutter_projects/un4seen/lib/src/features/profile/presentation/pages/terms_and_conditions_page.dart#L97-L143))**:
  * Displays an explicit zero-tolerance policy against objectionable content and abusive users, with reporting instructions and contact info.

---

### 3. Critical Fixes Requiring Client Action & Approval

The following items cannot be resolved in code alone and require backend/client action before submission:

#### Item 1: Backend Database Cleanup of Test/QA Submissions (High Risk)
In the screenshots submitted to Apple, the Competitions gallery displays:
* `"Trou Design by Afrin QA"` with an HR notice / salary slip image.
* `"dfdsffd by Unknown"` with a plain black t-shirt icon.
* Stale dates such as `"Entries Close: 22 Oct 2026"`.

These entries are fetched dynamically from the live backend API (`/competitions/all` and `/competitions/gallery/`). If an Apple reviewer opens the app and sees test junk or past dates, they frequently reject under **Guideline 2.1 (App Completeness)** or **Guideline 4.0 (Design / Minimum Functionality)**.
* **Action Required**: The backend administrator must delete these test entries from the database and ensure any active competition has realistic dirt bike graphics imagery and valid future dates.

#### Item 2: Legal Review of "Paid Membership = Automatic Entry" (Guideline 5.3)
In the app copy, it states: *"Every active paid Syndicate member is automatically entered."*
If entry is tied strictly to paid membership and winners are chosen by chance, gambling regulators and Apple Guideline 5.3 may classify it as an illegal lottery.
* We have added standard **"No Purchase Necessary / Free Alternative Method of Entry (AMOE)"** terms to the official rules (via online form or mail-in).
* **Action Required**: Confirm with the client:
  1. What physical mailing address or online URL will be used for free AMOE submissions?
  2. Are entries strictly restricted to New Zealand residents aged 18+, or open internationally?
  3. Has a New Zealand lawyer reviewed the Syndicate membership structure to ensure compliance with the NZ Gambling Act 2003 (e.g., sales promotion lottery exemptions)?

#### Item 3: Apple Review Demo Credentials
Ensure the demo account credentials provided in App Store Connect (*App Review Information*) have an active Syndicate subscription status, so the Apple reviewer can inspect all member-only giveaway and competition screens without obstruction.

---

### 4. Ready-to-Send Checklist & Questions for the Client

Copy and send this message to the client:

```markdown
Hi J,

We have completed the in-app implementation for Apple Issue 3 and added safeguards to ensure the app passes review smoothly.

1. New Build Requirement:
   - A new build IS required because we had to add permanent in-app Competition Rules screens, links, and the Apple disclaimer inside the app code. 
   - Issues 1 & 2 (Age Rating: UGC = Yes, Contests = Frequent) can be configured directly in App Store Connect.

2. What We Have Built In-App:
   - Added a permanent "Official Competition Rules" page containing the exact Apple non-sponsorship statement:
     "Apple Inc. is not a sponsor of, and is not involved in any way with, any competitions, giveaways, prize draws or sweepstakes offered through the Un4seen Syndicate app."
   - Added permanent access points in the Competitions tab, Giveaway tab, Settings screen, and at the point of design submission (visible at all times, even when no contests are running).
   - Added full Apple Guideline 1.2 compliance: in-app reporting of objectionable content and user blocking across Stories, Competition Designs, and Member Profiles, with a zero-tolerance EULA policy.

3. Action Needed From Your Side Before We Resubmit:
   a) Backend Test Data Cleanup:
      In the review screenshots, Apple saw test entries like "Trou Design by Afrin QA" (with an HR salary notice) and "dfdsffd by Unknown". Could your backend team delete these test entries from the database and ensure the active competition has real dirt bike graphics and future dates? Apple will reject if they see internal test data.
   b) Free Method of Entry (AMOE):
      To prevent Apple or gambling authorities from flagging the giveaways as an illegal lottery ("pay to enter prize draw"), the rules state "No purchase necessary" and include a free alternative entry method. Please confirm what email or mailing address you want listed for free entries (we currently put support@un4seenworld.com).
   c) Age Rating in App Store Connect:
      - App Information → Age Rating → Edit
      - Set "User-Generated Content" to YES.
      - Set "Contests" to FREQUENT.
      - Save.
   d) Review Account:
      Please confirm the demo credentials provided in App Store Connect have active Syndicate membership so the reviewer can access all screens.

Once you have cleaned up the test database entries and updated the Age Rating, we will upload the new build and provide a response template for the Resolution Center.
```

---

### 5. Suggested Resolution Center Response (For Resubmission)

```text
Dear Apple Review Team,

Thank you for your feedback. We have addressed all three items in Build [NEW_BUILD_NUMBER]:

1. Age Rating – User-Generated Content:
   Updated to YES in App Store Connect.

2. Age Rating – Contests:
   Updated to FREQUENT in App Store Connect.

3. Competition Rules & Apple Disclaimer (Guideline 5.3):
   We have added a permanent Official Competition Rules screen accessible at all times from the Competitions section, the Giveaway section, the Settings menu, and at the point of design submission.
   The rules include the full eligibility, entry methods (including a free alternative method of entry with no purchase necessary), draw dates, prize valuation in NZD, winner selection procedures, and the explicit Apple non-sponsorship statement:
   "Apple Inc. is not a sponsor of, and is not involved in any way with, any competitions, giveaways, prize draws or sweepstakes offered through the Un4seen Syndicate app."

4. User-Generated Content Safety (Guideline 1.2):
   In conjunction with declaring UGC, we have implemented tools to report objectionable content and block abusive users across Stories, Competition Designs, and Member Profiles, backed by our zero-tolerance community standards policy.

Please let us know if any further information is needed.
```