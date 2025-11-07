import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../../../../../core/utilities/app_convert_date_time.dart';
import '../../../../../core/widgets/app_adaptive_date.dart';
import '../../../../common/subject/data/model/subject_list_response_teacher_model.dart';
import '../../data/model/attendance_model.dart';
import '../bloc/teacher_attendance_bloc.dart';

class FilteringAttendanceWidget extends StatefulWidget {
  final AttendanceModel attendanceModel;
  final ValueNotifier<DateTime> attendanceDate;
  final ValueNotifier<SubjectListResponseTeacherModel?> selectedSubject;

  const FilteringAttendanceWidget({
    super.key,
    required this.attendanceModel,
    required this.attendanceDate,
    required this.selectedSubject,
  });

  @override
  State<FilteringAttendanceWidget> createState() =>
      _FilteringAttendanceWidgetState();
}

class _FilteringAttendanceWidgetState extends State<FilteringAttendanceWidget> {
  List<SubjectListResponseTeacherModel> subjectList = [];
  int? subjectId;
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // //! Subject Dropdown
        // Expanded(
        //   child: BlocBuilder<SubjectBloc, SubjectState>(
        //     builder: (context, state) {
        //       if (state is GetSubjectSuccess) {
        //         subjectList = state.subjectResponseModel;

        //         if (subjectList.isNotEmpty) {
        //            subjectId = widget.attendanceModel.semesterId;
        //           final matchedSubject = subjectList.firstWhere(
        //             (subject) => subject.semesterId == subjectId,
        //             orElse: () => subjectList.first,
        //           );
        //           widget.selectedSubject.value = matchedSubject;
        //         }
        //       }

        //       return InkWell(
        //         onTap: () async {
        //           if (subjectList.isEmpty) {
        //             ScaffoldMessenger.of(context).showSnackBar(
        //               const SnackBar(content: Text("কোন সাবজেক্ট পাওয়া যায়নি")),
        //             );
        //             return;
        //           }
        //           final selected = await showSelectionBottomSheetList<
        //               SubjectListResponseTeacherModel>(
        //             context: context,
        //             items: subjectList,
        //             itemLabel: (item) => item.subjectName ?? "",
        //           );
        //           if (selected != null) {
        //             widget.selectedSubject.value = selected;
        //             subjectId = selected.semesterId;
        //               widget.attendanceModel.semesterId = subjectId!;

        //           } else {
        //             widget.selectedSubject.value = subjectList.first;
        //             subjectId = subjectList.first.semesterId;
        //               widget.attendanceModel.semesterId = subjectId!;
        //           }
        //         },
        //         child: Container(
        //           padding: const EdgeInsets.symmetric(
        //             horizontal: AppSizes.insidePadding,
        //             vertical: 10,
        //           ),
        //           decoration: BoxDecoration(
        //             color: AppColors.grey,
        //             borderRadius: BorderRadius.circular(8),
        //             border: Border.all(color: Colors.black, width: 1.5),
        //           ),
        //           child: Row(
        //             children: [
        //               const Icon(Icons.arrow_drop_down,
        //                   size: 20, color: Colors.black),
        //               const SizedBox(width: 6),
        //               Expanded(
        //                 child: ValueListenableBuilder<
        //                     SubjectListResponseTeacherModel?>(
        //                   valueListenable: widget.selectedSubject,
        //                   builder: (context, value, child) {
        //                     return Text(
        //                       value?.subjectName ?? "সাবজেক্ট",
        //                       overflow: TextOverflow.ellipsis,
        //                       style: AppTextStyles.normalLight(
        //                         context,
        //                       ).copyWith(fontSize: 14),
        //                     );
        //                   },
        //                 ),
        //               ),
        //             ],
        //           ),
        //         ),
        //       );
        //     },
        //   ),
        // ),

        //! Date Picker
        SizedBox(
          height: 40,
          width: 140,
          child: ValueListenableBuilder(
            valueListenable: widget.attendanceDate,
            builder: (context, value, child) {
              return InkWell(
                onTap: () async {
                  await pickAdaptiveDate(
                    context: context,
                    notifier: widget.attendanceDate,
                    initialDate: value,
                    firstDate: DateTime(DateTime.now().year - 1),
                    lastDate: DateTime(DateTime.now().year + 100),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.insidePadding,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffd9d9d9),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_month,
                        size: 20,
                        color: Colors.black,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          "${formatDateTime(dateTime: value, format: "yyyy-MM-dd")}",
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.normalLight(
                            context,
                          ).copyWith(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(width: 10),

        //! Filter Button
        InkWell(
          onTap: () {
            context.read<TeacherAttendanceBloc>().add(
              GetStudentListEvent(
                id: widget.attendanceModel.batchId,
                subjectId: widget.attendanceModel.semesterId,
                date: DateFormat(
                  "yyyy-MM-dd",
                ).format(widget.attendanceDate.value),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "ফিল্টার",
              style: AppTextStyles.normalBold(
                context,
              ).copyWith(fontSize: 16, color: AppColors.white),
            ),
          ),
        ),
      ],
    );
  }
}
