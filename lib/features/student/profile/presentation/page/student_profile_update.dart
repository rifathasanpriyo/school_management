import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../../../../../core/model/send_file_model.dart';
import '../../../../../core/utilities/app_convert_date_time.dart';
import '../../../../../core/widgets/app_adaptive_date.dart';
import '../../../../../core/widgets/app_bar.dart';
import '../../../../../core/widgets/app_bottom_list.dart';
import '../../../../../core/widgets/app_image_view.dart';
import '../../../../../core/widgets/app_input_widgets.dart';
import '../../../../../core/widgets/app_snackbar.dart';
import '../../../../../core/widgets/pick_image.dart';
import '../../data/model/student_profile_response_model.dart';
import '../../data/model/student_profile_update_request_model.dart';
import '../bloc/student_profile_bloc.dart';

class StudentProfileUpdatePage extends StatefulWidget {
  const StudentProfileUpdatePage({super.key});

  @override
  State<StudentProfileUpdatePage> createState() =>
      _StudentProfileUpdatePageState();
}

class _StudentProfileUpdatePageState extends State<StudentProfileUpdatePage> {
  int _currentStep = 0;

  // Controllers
  TextEditingController birthRegNo = TextEditingController();
  TextEditingController permanentAddressController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();
  TextEditingController presentZipCodeController = TextEditingController();
  TextEditingController thanaController = TextEditingController();
  TextEditingController presentThanaController = TextEditingController();
  TextEditingController presentAddressController = TextEditingController();
  TextEditingController fatherNameController = TextEditingController();
  TextEditingController fatherNidController = TextEditingController();
  TextEditingController fatherPhoneController = TextEditingController();
  TextEditingController motherNameController = TextEditingController();
  TextEditingController motherNidController = TextEditingController();
  TextEditingController motherPhoneController = TextEditingController();
  TextEditingController localGuardianController = TextEditingController();
  TextEditingController localGuardianRelationController =
      TextEditingController();
  TextEditingController localGuardianNidController = TextEditingController();
  TextEditingController localGuardianPhoneController = TextEditingController();
  TextEditingController localGuardianEmaPhoneController =
      TextEditingController();

  XFile? photo;
  String networkImage = '';
  StudentProfileResponseModel? studentProfile;
  ValueNotifier<String> religion = ValueNotifier('ধর্ম নির্বাচন');
  ValueNotifier<String> gender = ValueNotifier('লিঙ্গ নির্বাচন');
  ValueNotifier<String> permanentAddressDivision = ValueNotifier(
    'বিভাগ নির্বাচন',
  );
  ValueNotifier<String> presentAddressDivision = ValueNotifier(
    'বিভাগ নির্বাচন',
  );
  ValueNotifier<String> bloodGroup = ValueNotifier(
    'রক্তের গ্রুপ নির্বাচন',
  );
  ValueNotifier<DateTime> dateOfBirth = ValueNotifier(DateTime.now());
  @override
  void dispose() {
    birthRegNo.dispose();
    permanentAddressController.dispose();
    zipCodeController.dispose();
    presentZipCodeController.dispose();
    thanaController.dispose();
    presentThanaController.dispose();
    presentAddressController.dispose();
    fatherNameController.dispose();
    fatherNidController.dispose();
    fatherPhoneController.dispose();
    motherNameController.dispose();
    motherNidController.dispose();
    motherPhoneController.dispose();
    localGuardianController.dispose();
    localGuardianRelationController.dispose();
    localGuardianPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "প্রোফাইল"),
      body: BlocConsumer<StudentProfileBloc, StudentProfileState>(
        listener: (context, state) {
          if (state is StudentProfileUpdateLoading) {
            AppBottomSheets.showLoading(context, message: "Loading...");
          } else if (state is StudentProfileUpdateSuccess) {
            AppBottomSheets.hide(context);
            context.read<StudentProfileBloc>().add(GetStudentProfileEvent());
            _currentStep += 1;
            AppBottomSheets.showSuccess(
              context,
              message: "Profile updated successfully",
            );
          } else if (state is StudentProfileUpdateError) {
            AppBottomSheets.hide(context);
            context.read<StudentProfileBloc>().add(GetStudentProfileEvent());
            AppBottomSheets.showError(context, message: "Something went wrong");
          }
        },
        builder: (context, state) {
          if (state is StudentProfileSuccess) {
            studentProfile = state.studentProfileResponseModel;
            birthRegNo.text = studentProfile?.dobNo ?? '';
            final dbDateTime = DateTime.tryParse(
              studentProfile?.dobDate ?? '',
            )?.toLocal();
            if (dbDateTime != null) {
              dateOfBirth.value = dbDateTime;
            }
            log(
              "====DOB from DB: ${studentProfile?.dobDate}, Parsed: $dbDateTime , Notifier: ${dateOfBirth.value}",
            );
            bloodGroup.value = studentProfile?.bloodGroup ?? '';
            permanentAddressController.text =
                studentProfile?.permanentAddress ?? '';
            zipCodeController.text = studentProfile?.permanentPostalCode ?? '';
            presentZipCodeController.text =
                studentProfile?.presentPostalCode ?? '';
            thanaController.text = studentProfile?.permanentThana ?? '';
            presentAddressController.text =
                studentProfile?.presentAddress ?? '';
            presentThanaController.text = studentProfile?.presentThana ?? '';
            fatherNameController.text = studentProfile?.fatherName ?? '';
            fatherNidController.text = studentProfile?.fatherNidNo ?? '';
            fatherPhoneController.text = studentProfile?.fatherPhone ?? '';
            motherNameController.text = studentProfile?.motherName ?? '';
            motherNidController.text = studentProfile?.motherNidNo ?? '';
            motherPhoneController.text = studentProfile?.motherPhone ?? '';
            localGuardianController.text =
                studentProfile?.localGuardianName ?? '';
            localGuardianNidController.text =
                studentProfile?.localGuardianNidNo ?? '';
            localGuardianPhoneController.text =
                studentProfile?.localGuardianPhone ?? '';
            localGuardianRelationController.text =
                studentProfile?.localGuardianRelation ?? '';

            // dropdowns
            gender.value = studentProfile?.gender ?? 'লিঙ্গ নির্বাচন';
            religion.value = studentProfile?.religion ?? 'ধর্ম নির্বাচন';
            permanentAddressDivision.value =
                studentProfile?.permanentDivision ?? 'বিভাগ নির্বাচন';
            presentAddressDivision.value =
                studentProfile?.presentDivision ?? 'বিভাগ নির্বাচন';
            bloodGroup.value =
                studentProfile?.bloodGroup ?? 'রক্তের গ্রুপ নির্বাচন';
          }

          return Stepper(
            type: StepperType.vertical,
            currentStep: _currentStep,
            onStepTapped: (step) => setState(() => _currentStep = step),
            onStepContinue: _onStepContinue,
            onStepCancel: _onStepCancel,
            steps: _buildSteps(context),
            controlsBuilder: (context, details) {
              return Row(
                children: [
                  SizedBox(
                    height: 36, // adjust height
                    width: 100, // adjust width
                    child: ElevatedButton(
                      onPressed: () {
                        //details.onStepContinue;
                        final dbDateTime = DateTime.tryParse(
                          studentProfile?.dobDate ?? '',
                        )?.toLocal();
                        final selected = dateOfBirth.value;
                        final dobDate =
                            (dbDateTime != null &&
                                dbDateTime.year == selected.year &&
                                dbDateTime.month == selected.month &&
                                dbDateTime.day == selected.day)
                            ? null
                            : DateFormat("yyyy-MM-dd").format(selected);

                        final studentProfileUpdateRequestModel =
                            StudentProfileUpdateRequestModel(
                              dobNo:
                                  birthRegNo.text.trim() ==
                                      (studentProfile?.dobNo ?? "").trim()
                                  ? null
                                  : birthRegNo.text.trim(),
                              dobDate: dobDate,
                              religion:
                                  (religion.value == 'ধর্ম নির্বাচন' ||
                                      religion.value.trim() ==
                                          (studentProfile?.religion ?? "")
                                              .trim())
                                  ? null
                                  : religion.value.trim(),
                              gender:
                                  (gender.value == 'লিঙ্গ নির্বাচন' ||
                                      gender.value.trim() ==
                                          (studentProfile?.gender ?? "").trim())
                                  ? null
                                  : gender.value.trim(),
                              bloodGroup:
                                  (bloodGroup.value ==
                                          'রক্তের গ্রুপ নির্বাচন' ||
                                      bloodGroup.value.trim() ==
                                          (studentProfile?.bloodGroup ?? "")
                                              .trim())
                                  ? null
                                  : bloodGroup.value.trim(),
                              permanentAddress:
                                  permanentAddressController.text.trim() ==
                                      (studentProfile?.permanentAddress ?? "")
                                          .trim()
                                  ? null
                                  : permanentAddressController.text.trim(),
                              permanentPostalCode:
                                  zipCodeController.text.trim() ==
                                      (studentProfile?.permanentPostalCode ??
                                              "")
                                          .trim()
                                  ? null
                                  : zipCodeController.text.trim(),
                              permanentThana:
                                  thanaController.text.trim() ==
                                      (studentProfile?.permanentThana ?? "")
                                          .trim()
                                  ? null
                                  : thanaController.text.trim(),
                              permanentDivision:
                                  (permanentAddressDivision.value ==
                                          'বিভাগ নির্বাচন' ||
                                      permanentAddressDivision.value.trim() ==
                                          (studentProfile?.permanentDivision ??
                                                  "")
                                              .trim())
                                  ? null
                                  : permanentAddressDivision.value.trim(),
                              presentAddress:
                                  presentAddressController.text.trim() ==
                                      (studentProfile?.presentAddress ?? "")
                                          .trim()
                                  ? null
                                  : presentAddressController.text.trim(),
                              presentThana:
                                  presentThanaController.text.trim() ==
                                      (studentProfile?.presentThana ?? "")
                                          .trim()
                                  ? null
                                  : presentThanaController.text.trim(),
                              presentPostelCode:
                                  presentZipCodeController.text.trim() ==
                                      (studentProfile?.presentPostalCode ?? "")
                                          .trim()
                                  ? null
                                  : presentZipCodeController.text.trim(),
                              fatherName:
                                  fatherNameController.text.trim() ==
                                      (studentProfile?.fatherName ?? "").trim()
                                  ? null
                                  : fatherNameController.text.trim(),
                              fatherNidNo:
                                  fatherNidController.text.trim() ==
                                      (studentProfile?.fatherNidNo ?? "").trim()
                                  ? null
                                  : fatherNidController.text.trim(),
                              fatherPhone:
                                  fatherPhoneController.text.trim() ==
                                      (studentProfile?.fatherPhone ?? "").trim()
                                  ? null
                                  : fatherPhoneController.text.trim(),

                              motherName:
                                  motherNameController.text.trim() ==
                                      (studentProfile?.motherName ?? "").trim()
                                  ? null
                                  : motherNameController.text.trim(),
                              motherNidNo:
                                  motherNidController.text.trim() ==
                                      (studentProfile?.motherNidNo ?? "").trim()
                                  ? null
                                  : motherNidController.text.trim(),
                              motherPhone:
                                  motherPhoneController.text.trim() ==
                                      (studentProfile?.motherPhone ?? "").trim()
                                  ? null
                                  : motherPhoneController.text.trim(),

                              localGuardianName:
                                  localGuardianController.text.trim() ==
                                      (studentProfile?.localGuardianName ?? "")
                                          .trim()
                                  ? null
                                  : localGuardianController.text.trim(),
                              localGuardianNidNo:
                                  localGuardianNidController.text.trim() ==
                                      (studentProfile?.localGuardianNidNo ?? "")
                                          .trim()
                                  ? null
                                  : localGuardianNidController.text.trim(),
                              localGuardianRelation:
                                  localGuardianRelationController.text.trim() ==
                                      (studentProfile?.localGuardianRelation ??
                                              "")
                                          .trim()
                                  ? null
                                  : localGuardianRelationController.text.trim(),
                              localGuardianPhone:
                                  localGuardianPhoneController.text.trim() ==
                                      (studentProfile?.localGuardianPhone ?? "")
                                          .trim()
                                  ? null
                                  : localGuardianPhoneController.text.trim(),

                              presentDivision:
                                  (presentAddressDivision.value ==
                                          'বিভাগ নির্বাচন' ||
                                      presentAddressDivision.value.trim() ==
                                          (studentProfile?.presentDivision ??
                                                  "")
                                              .trim())
                                  ? null
                                  : presentAddressDivision.value.trim(),
                              name:
                                  studentProfile?.name?.trim() ==
                                      (studentProfile?.name?.trim() ?? "")
                                  ? null
                                  : studentProfile?.name?.trim(),
                            );

                        context.read<StudentProfileBloc>().add(
                          UpdateStudentProfileEvent(
                            payload: studentProfileUpdateRequestModel,
                            files: photo != null
                                ? [
                                    SendFileModel(
                                      filePath: photo!.path,
                                      key: "photo",
                                    ),
                                  ]
                                : [],
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        minimumSize: const Size(
                          0,
                          36,
                        ), // ensures button doesn't stretch
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ), // optional
                      ),
                      child: const Text(
                        "আপডেট",
                        style: TextStyle(color: AppColors.white, fontSize: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (_currentStep != 0)
                    TextButton(
                      onPressed: details.onStepCancel,
                      child: const Text('Back'),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  // Stepper logic
  void _onStepContinue() {
    if (_currentStep < 2) {
      setState(() => _currentStep += 1);
    } else {
      // Optional final step action
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    }
  }

  List<Step> _buildSteps(BuildContext context) {
    return [
      Step(
        title: const Text('ব্যক্তিগত তথ্য'),
        isActive: _currentStep >= 0,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                photo != null
                    ? Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Image.file(File(photo!.path), fit: BoxFit.cover),
                      )
                    : AppCachedNetworkImage(
                        url: studentProfile?.photo ?? '',
                        height: 90,
                        width: 90,
                        isPerson: true,
                      ),
                Card(
                  child: IconButton(
                    onPressed: () async {
                      photo = await appPickImage(context);
                      if (photo != null) {
                        setState(() {});
                      }
                    },
                    icon: const Icon(Icons.camera_alt_rounded, size: 12),
                  ),
                ),
              ],
            ),
            profileInfoList(context, "জন্ম নিবন্ধন নং", birthRegNo),
            SizedBox(height: AppSizes.insidePadding),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    'জন্ম তারিখ',
                    style: AppTextStyles.normalLight(
                      context,
                    ).copyWith(fontSize: 16),
                  ),
                ),
                const Text(" : "),
                Expanded(
                  child: ValueListenableBuilder(
                    valueListenable: dateOfBirth,
                    builder: (context, value, child) {
                      return InkWell(
                        onTap: () async {
                          await pickAdaptiveDate(
                            context: context,
                            notifier: dateOfBirth,
                            initialDate: value,
                            firstDate: DateTime(1900),
                            lastDate: DateTime(2100),
                          );
                        },
                        child: _buildBox(
                          child: Text(
                            "${formatDateTime(dateTime: value, format: "yyyy-MM-dd")}",
                            style: AppTextStyles.normalLight(
                              context,
                            ).copyWith(fontSize: 14),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.insidePadding),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    'ধর্ম',
                    style: AppTextStyles.normalLight(
                      context,
                    ).copyWith(fontSize: 16),
                  ),
                ),
                const Text(" : "),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final selected =
                          await showSelectionBottomSheetList<String>(
                            context: context,
                            items: religionList,
                            itemLabel: (item) => item,
                          );
                      if (selected != null) {
                        religion.value = selected;
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                      //margin: const EdgeInsets.symmetric(horizontal: AppSizes.insidePadding*2,),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_drop_down,
                            size: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: AppSizes.insidePadding),
                          ValueListenableBuilder(
                            valueListenable: religion,
                            builder: (context, value, child) {
                              return Text(
                                value,
                                style: AppTextStyles.normalLight(
                                  context,
                                ).copyWith(fontSize: 14),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.insidePadding),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    'লিঙ্গ',
                    style: AppTextStyles.normalLight(
                      context,
                    ).copyWith(fontSize: 16),
                  ),
                ),
                const Text(" : "),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final selected =
                          await showSelectionBottomSheetList<String>(
                            context: context,
                            items: genderList,
                            itemLabel: (item) => item,
                          );
                      if (selected != null) {
                        gender.value = selected;
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                      //margin: const EdgeInsets.symmetric(horizontal: AppSizes.insidePadding*2,),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_drop_down,
                            size: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: AppSizes.insidePadding),
                          ValueListenableBuilder(
                            valueListenable: gender,
                            builder: (context, value, child) {
                              return Text(
                                value,
                                style: AppTextStyles.normalLight(
                                  context,
                                ).copyWith(fontSize: 14),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.insidePadding),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    'রক্তের গ্রুপ',
                    style: AppTextStyles.normalLight(
                      context,
                    ).copyWith(fontSize: 16),
                  ),
                ),
                const Text(" : "),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final selected =
                          await showSelectionBottomSheetList<String>(
                            context: context,
                            items: bloodGroupList,
                            itemLabel: (item) => item,
                          );
                      if (selected != null) {
                        bloodGroup.value = selected;
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                      //margin: const EdgeInsets.symmetric(horizontal: AppSizes.insidePadding*2,),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_drop_down,
                            size: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: AppSizes.insidePadding),
                          ValueListenableBuilder(
                            valueListenable: bloodGroup,
                            builder: (context, value, child) {
                              return Text(
                                value,
                                style: AppTextStyles.normalLight(
                                  context,
                                ).copyWith(fontSize: 14),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.insidePadding),
            profileInfoList(
              context,
              "স্থায়ী ঠিকানা",
              permanentAddressController,
              isMultiLine: true,
            ),
            profileInfoList(context, "পোস্ট আইডি", zipCodeController),
            profileInfoList(context, "থানা", thanaController),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    'বিভাগ',
                    style: AppTextStyles.normalLight(
                      context,
                    ).copyWith(fontSize: 16),
                  ),
                ),
                const Text(" : "),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final selected =
                          await showSelectionBottomSheetList<String>(
                            context: context,
                            items: divisionList,
                            itemLabel: (item) => item,
                          );
                      if (selected != null) {
                        permanentAddressDivision.value = selected;
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                      //margin: const EdgeInsets.symmetric(horizontal: AppSizes.insidePadding*2,),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_drop_down,
                            size: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: AppSizes.insidePadding),
                          ValueListenableBuilder(
                            valueListenable: permanentAddressDivision,
                            builder: (context, value, child) {
                              return Text(
                                value,
                                style: AppTextStyles.normalLight(
                                  context,
                                ).copyWith(fontSize: 14),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            profileInfoList(
              context,
              "বর্তমান ঠিকানা",
              presentAddressController,
              isMultiLine: true,
            ),
            profileInfoList(context, "পোস্ট আইডি", presentZipCodeController),
            const SizedBox(height: 8),
          ],
        ),
      ),
      Step(
        title: const Text('পারিবারিক তথ্য'),
        isActive: _currentStep >= 1,
        content: Column(
          children: [
            profileInfoList(context, "পিতার নাম", fatherNameController),
            profileInfoList(context, "জাতীয় পরিচয়পত্র নং", fatherNidController),
            profileInfoList(context, "মোবাইল নম্বর", fatherPhoneController),
            Divider(),
            profileInfoList(context, "মাতার নাম", motherNameController),
            profileInfoList(context, "জাতীয় পরিচয়পত্র নং", motherNidController),
            profileInfoList(context, "মোবাইল নম্বর", motherPhoneController),
            const SizedBox(height: 8),
          ],
        ),
      ),
      Step(
        title: const Text('অন্যান্য তথ্য'),
        isActive: _currentStep >= 2,
        content: Column(
          children: [
            profileInfoList(
              context,
              "স্থানীয় গার্ডিয়ানের নাম",
              localGuardianRelationController,
            ),
            profileInfoList(
              context,
              "জাতীয় পরিচয়পত্র নং",
              localGuardianNidController,
            ),
            profileInfoList(
              context,
              "মোবাইল নম্বর",
              localGuardianPhoneController,
            ),
            const SizedBox(height: 8),
            // _updateButton(
            //   context,
            //   "অন্যান্য তথ্য আপডেট করুন",
            //   _updateOtherInfo,
            // ),
          ],
        ),
      ),
    ];
  }

  Widget _buildBox({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric( vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black, width: 1.5),
      ),
      child: Row(
        children: [
                    const Icon(AppIcons.arrowDown, size: 20, color: Colors.black),

          child,
        ],
      ),
    );
  }

  Widget profileField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 500,
        ), // max width to avoid overflow
        child: AppTextField(
          controller: controller,
          hintText: label,
          fillColor: true,
        ),
      ),
    );
  }

  Widget profileInfoList(
    BuildContext context,
    String key,
    TextEditingController controller, {
    bool? isMultiLine = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            key,
            style: AppTextStyles.normalLight(context).copyWith(fontSize: 16),
          ),
        ),
        const Text(" : "),
        Expanded(
          child: AppTextField(
            controller: controller,
            maxLine: isMultiLine! ? 1 : 1,
            fillColor: false,
          ),
        ),
      ],
    );
  }

  final List<String> religionList = [
    "ইসলাম",
    "হিন্দু",
    "বৌদ্ধ",
    "খ্রিষ্টান",
    "অন্যান্য",
  ];
  final List<String> genderList = ["পুরুষ", "মহিলা", "অন্যান্য"];
  final List<String> divisionList = [
    "ঢাকা",
    "চট্টগ্রাম",
    "রাজশাহী",
    "খুলনা",
    "বরিশাল",
    "সিলেট",
    "রংপুর",
    "ময়মনসিংহ",
  ];
  final List<String> bloodGroupList = [
    "A+",
    "A-",
    "B+",
    "B-",
    "AB+",
    "AB-",
    "O+",
    "O-",
  ];
}
