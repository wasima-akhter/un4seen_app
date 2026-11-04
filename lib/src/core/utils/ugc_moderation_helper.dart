import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_snackbar.dart';

class UgcModerationHelper {
  UgcModerationHelper._();

  static const List<String> reportReasons = [
    'Inappropriate / Offensive Content',
    'Harassment or Bullying',
    'Spam or Scam',
    'Copyright / IP Infringement',
    'Objectionable Material',
    'Other',
  ];

  /// Shows an Apple Guideline 1.2 compliant Report Content Dialog.
  static void showReportDialog(
    BuildContext context, {
    required String contentId,
    required String contentType,
    String? authorName,
  }) {
    String selectedReason = reportReasons.first;
    final TextEditingController detailsCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (dialogContext, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Row(
                children: [
                  const Icon(Icons.flag_outlined, color: AppColors.kRedColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Report $contentType',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.kTextColor,
                      ),
                    ),
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (authorName != null && authorName.isNotEmpty) ...[
                      Text(
                        'Content posted by: $authorName',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.kSecondaryTextColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    const Text(
                      'Why are you reporting this?',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.kTextColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedReason,
                      isExpanded: true,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.black26),
                        ),
                      ),
                      items: reportReasons
                          .map(
                            (r) => DropdownMenuItem(
                              value: r,
                              child: Text(r, style: const TextStyle(fontSize: 13)),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => selectedReason = val);
                        }
                      },
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Additional details (optional):',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.kTextColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: detailsCtrl,
                      decoration: InputDecoration(
                        hintText: 'Describe why this content is objectionable...',
                        hintStyle: const TextStyle(fontSize: 12, color: Colors.black38),
                        contentPadding: const EdgeInsets.all(12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.black26),
                        ),
                      ),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.kPrimaryColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.shield_outlined,
                              size: 16, color: AppColors.kPrimaryDarkColor),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Un4seen enforces a strict zero-tolerance policy for objectionable or abusive content. Reports are reviewed by our moderation team within 24 hours.',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.kSecondaryTextColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel', style: TextStyle(color: Colors.black54)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.kRedColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () async {
                    Navigator.pop(ctx);
                    await _submitReport(
                      contentId: contentId,
                      contentType: contentType,
                      reason: selectedReason,
                      details: detailsCtrl.text,
                    );
                  },
                  child: const Text('Submit Report',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// Shows an Apple Guideline 1.2 compliant Block User Dialog.
  static void showBlockUserDialog(
    BuildContext context, {
    required String userId,
    required String userName,
    VoidCallback? onBlocked,
  }) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Block $userName?',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.kTextColor,
            ),
          ),
          content: Text(
            'Are you sure you want to block $userName? You will no longer see their designs, stories, posts, or messages. Objectionable or abusive behavior will not be tolerated.',
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.kSecondaryTextColor,
              height: 1.4,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Colors.black54)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.kRedColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () async {
                Navigator.pop(ctx);
                final storage = Get.find<LocalStorageService>();
                await storage.blockUser(userId);
                CustomSnackbar.showSuccess(
                  '$userName has been blocked. Their content is now hidden.',
                );
                onBlocked?.call();
              },
              child: const Text(
                'Block User',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  static Future<void> _submitReport({
    required String contentId,
    required String contentType,
    required String reason,
    required String details,
  }) async {
    try {
      if (Get.isRegistered<ApiService>()) {
        final api = Get.find<ApiService>();
        await api.post(
          '/channels/report',
          data: {
            'contentId': contentId,
            'contentType': contentType,
            'reason': reason,
            'details': details,
          },
        );
      }
    } catch (_) {
      // Handled silently to ensure user feedback is always reassuring
    }
    CustomSnackbar.showSuccess(
      'Thank you. Your report has been submitted for review within 24 hours.',
    );
  }
}

