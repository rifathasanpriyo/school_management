import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../../../../../core/model/send_file_model.dart';
import '../../../../../core/widgets/app_bar.dart';
import '../../../../../core/widgets/app_bottom_list.dart';
import '../../../../../core/widgets/app_image_view.dart';
import '../../../../../core/widgets/app_input_widgets.dart';
import '../../../../../core/widgets/app_snackbar.dart';
import '../../../../../core/widgets/pick_image.dart';
import '../../data/model/teacher_profile_response_model.dart';
import '../../data/model/teacher_profile_update_request_model.dart';
import '../bloc/teacher_profile_bloc.dart';

class TeacherProfileUpdatePage extends StatefulWidget {
  const TeacherProfileUpdatePage({super.key});

  @override
  State<TeacherProfileUpdatePage> createState() =>
      _TeacherProfileUpdatePageState();
}

class _TeacherProfileUpdatePageState extends State<TeacherProfileUpdatePage> {
  int _currentStep = 0;

  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController fatherNameController = TextEditingController();
  TextEditingController motherNameController = TextEditingController();
  TextEditingController presentAddressController = TextEditingController();
  TextEditingController permanentAddressController = TextEditingController();
  // TextEditingController bloodGroupController = TextEditingController();
  ValueNotifier<String> gender = ValueNotifier('লিঙ্গ নির্বাচন করুন');
  ValueNotifier<String> bloodGroup = ValueNotifier(
    'রক্তের গ্রুপ নির্বাচন করুন',
  );
  final List<String> genderList = ["পুরুষ", "মহিলা", "অন্যান্য"];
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

  XFile? photo;
  String networkImage = '';
  TeacherProfileResponseModel? teacherProfile;

  @override
  void dispose() {
    emailController.dispose();
    phoneController.dispose();
    fatherNameController.dispose();
    motherNameController.dispose();
    presentAddressController.dispose();
    permanentAddressController.dispose();
    // bloodGroupController.dispose();
    super.dispose();
  }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(title: "প্রোফাইল",),

      body: BlocConsumer<TeacherProfileBloc, TeacherProfileState>(
        listener: (context, state) {
          if (state is TeacherProfileUpdateLoading) {
            AppBottomSheets.showLoading(context, message: "Loading...");
          } else if (state is TeacherProfileUpdateSuccess) {
            AppBottomSheets.hide(context);
            context.read<TeacherProfileBloc>().add(GetTeacherProfileEvent());

            AppBottomSheets.showSuccess(
              context,
              message: "Profile updated successfully",
            );
          } else if (state is TeacherProfileUpdateError) {
            AppBottomSheets.hide(context);
            context.read<TeacherProfileBloc>().add(GetTeacherProfileEvent());
            AppBottomSheets.showError(context, message: state.message);
          }
        },
        builder: (context, state) {
          if (state is TeacherProfileSuccess) {
            teacherProfile = state.teacherProfileResponseModel;
            phoneController.text = teacherProfile?.phone ?? "";
            emailController.text = teacherProfile?.email ?? "";
            fatherNameController.text = teacherProfile?.fatherName ?? "";
            motherNameController.text = teacherProfile?.motherName ?? "";
            presentAddressController.text =
                teacherProfile?.presentAddress ?? "";
            permanentAddressController.text =
                teacherProfile?.permanentAddress ?? "";
            gender.value = teacherProfile?.gender ?? 'লিঙ্গ নির্বাচন';
            bloodGroup.value =
                teacherProfile?.bloodGroup ?? 'রক্তের গ্রুপ নির্বাচন';

            final serverPhoto = teacherProfile?.photo;
            networkImage =
                (serverPhoto == null ||
                    serverPhoto.isEmpty ||
                    serverPhoto.contains("https://shorturl.at"))
                ? 'https://shorturl.at/RfnsS'
                : serverPhoto;
            log("======== photo ======  $serverPhoto");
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
                        final teacherProfileUpdateRequestModel =
                            TeacherProfileUpdateRequestModel(
                              email:
                                  emailController.text.trim() ==
                                      (teacherProfile?.email ?? "").trim()
                                  ? null
                                  : emailController.text.trim(),
                              phone:
                                  phoneController.text.trim() ==
                                      (teacherProfile?.phone ?? "").trim()
                                  ? null
                                  : phoneController.text.trim(),
                              fatherName:
                                  fatherNameController.text.trim() ==
                                      (teacherProfile?.fatherName ?? "").trim()
                                  ? null
                                  : fatherNameController.text.trim(),
                              motherName:
                                  motherNameController.text.trim() ==
                                      (teacherProfile?.motherName ?? "").trim()
                                  ? null
                                  : motherNameController.text.trim(),
                              presentAddress:
                                  presentAddressController.text.trim() ==
                                      (teacherProfile?.presentAddress ?? "")
                                          .trim()
                                  ? null
                                  : presentAddressController.text.trim(),
                              permanentAddress:
                                  permanentAddressController.text.trim() ==
                                      (teacherProfile?.permanentAddress ?? "")
                                          .trim()
                                  ? null
                                  : permanentAddressController.text.trim(),
                              gender:
                                  (gender.value == "লিঙ্গ নির্বাচন" ||
                                      gender.value.trim() ==
                                          (teacherProfile?.gender ?? "").trim())
                                  ? null
                                  : gender.value.trim(),
                              bloodGroup:
                                  (bloodGroup.value ==
                                          "রক্তের গ্রুপ নির্বাচন" ||
                                      bloodGroup.value.trim() ==
                                          (teacherProfile?.bloodGroup ?? "")
                                              .trim())
                                  ? null
                                  : bloodGroup.value.trim(),
                            );
                        context.read<TeacherProfileBloc>().add(
                          UpdateTeacherProfileEvent(
                            payload: teacherProfileUpdateRequestModel,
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
                        url: teacherProfile?.photo ?? '',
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
            profileInfoList(context, "ফোন নম্বর", phoneController),

            profileInfoList(context, "ইমেইল", emailController),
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

            profileInfoList(
              context,
              "বর্তমান ঠিকানা",
              presentAddressController,
              isMultiLine: true,
            ),
            // profileInfoList(context, "পোস্ট আইডি", presentZipCodeController),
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

            Divider(),
            profileInfoList(context, "মাতার নাম", motherNameController),

            const SizedBox(height: 8),
          ],
        ),
      ),
    ];
  }

  Widget profileInfoList(
    BuildContext context,
    String key,
    TextEditingController controller, {
    bool? isMultiLine = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.insidePadding / 3),
      child: Row(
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
      ),
    );
  }
}
