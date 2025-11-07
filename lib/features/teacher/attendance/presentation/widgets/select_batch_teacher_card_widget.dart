import 'package:flutter/material.dart';
import 'package:polytech/core/utilities/app_convert_date_time.dart';

import '../../../../../app/route/app_routes.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../../data/model/attendance_model.dart';
import '../../data/model/batch_over_view_teacher_response_model.dart';

class SelectBatchTeacherCardWidget extends StatefulWidget {
  final BatchOverViewTeacherResponseModel batchOverViewTeacherResponseModel;
  const SelectBatchTeacherCardWidget({
    super.key,
    required this.batchOverViewTeacherResponseModel,
  });

  @override
  State<SelectBatchTeacherCardWidget> createState() =>
      _SelectBatchTeacherCardWidgetState();
}

class _SelectBatchTeacherCardWidgetState
    extends State<SelectBatchTeacherCardWidget> {
  @override
  Widget build(BuildContext context) {
    final batchOverView = widget.batchOverViewTeacherResponseModel;

    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.attendanceTeacherPage,
          arguments: AttendanceModel(
            batchId: batchOverView.subjectSemesterId!,
            semesterId: batchOverView.subjectSemesterId!,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.insidePadding / 2,
          vertical: AppSizes.insidePadding,
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: AppSizes.bodyPadding,
          vertical: AppSizes.bodyPadding / 2,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          boxShadow: [AppColors.appShadow],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(
                          AppSizes.insidePadding / 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.blue.withAlpha(60),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(AppIcons.subject),
                      ),
                      const SizedBox(width: AppSizes.bodyPadding),
                      Flexible(
                        child: Text(
                          batchOverView.subject ?? "",
                          style: AppTextStyles.normalBold(
                            context,
                          ).copyWith(fontSize: 16),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 2,
                    horizontal: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.orange.withAlpha(40),
                    borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                  ),
                  child: Row(
                    children: [
                      Icon(AppIcons.pending, color: AppColors.orange, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "${batchOverView.status}",
                        style: AppTextStyles.normalBold(
                          context,
                        ).copyWith(color: AppColors.orange, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.insidePadding),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "শিক্ষার্থীর সংখ্যা: ${batchOverView.students}",
                  style: AppTextStyles.normalBold(
                    context,
                  ).copyWith(fontSize: 14),
                ),
                Text(
                  "শুরু তারিখ: ${formatDateTime(dateTime: batchOverView.startDate, format: "yyyy-MM-dd")}",
                  style: AppTextStyles.normalLight(
                    context,
                  ).copyWith(fontSize: 10),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "সেমিস্টার আইডি: ${batchOverView.semesterCode}",
                  style: AppTextStyles.normalBold(
                    context,
                  ).copyWith(fontSize: 14),
                ),
                batchOverView.endDate == null
                    ? Icon(AppIcons.arrow, color: AppColors.blue)
                    : Text(
                        "শেষ তারিখ: ${formatDateTime(dateTime: batchOverView.endDate, format: "yyyy-MM-dd")}",
                        style: AppTextStyles.normalLight(
                          context,
                        ).copyWith(fontSize: 10),
                      ),
                // Icon(AppIcons.arrow, color: AppColors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
