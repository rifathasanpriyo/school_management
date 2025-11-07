import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_images.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/app_values.dart';
import '../../../../../core/widgets/app_bar.dart';
import '../../../../../core/widgets/app_image_view.dart';
import '../../../profile/data/model/teacher_profile_response_model.dart';
import '../../../profile/presentation/bloc/teacher_profile_bloc.dart';
import '../widgets/teacher_header_widget.dart';
import '../widgets/teacher_menu_widget.dart';

class TeacherDashboardPage extends StatefulWidget {
  const TeacherDashboardPage({super.key});

  @override
  State<TeacherDashboardPage> createState() => _TeacherDashboardPageState();
}

class _TeacherDashboardPageState extends State<TeacherDashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
           appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder<TeacherProfileBloc, TeacherProfileState>(
          builder: (context, state) {
            String? instituteName;
            String? imageUrl;
            if (state is TeacherProfileSuccess) {
              instituteName =
                  state.teacherProfileResponseModel.instituteName ??
                  AppValues.appName;

              imageUrl =
                  state.teacherProfileResponseModel.instituteLogo ??"";
            }
            return CustomAppBar(
              showBack: false,
              value: 'Logout',
              title: instituteName,
              imageUrl: imageUrl,
            );
          },
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppSizes.bodyPadding,
              vertical: AppSizes.bodyPadding,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.insidePadding * 2,
              vertical: AppSizes.insidePadding,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.blue, width: 2),
            ),
            child: BlocBuilder<TeacherProfileBloc, TeacherProfileState>(
              builder: (context, state) {
                TeacherProfileResponseModel? teacherProfile;
                if (state is TeacherProfileSuccess) {
                  teacherProfile = state.teacherProfileResponseModel;
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: "profile_image",
                      child: AppCachedNetworkImage(
                        url: teacherProfile?.photo ?? "",
                        height: 100,
                        width: 100,
                        isPerson: false,
                      ),
                    ),
                    Expanded(
                      child: TeacherHeaderWidget(
                        teacherProfile: teacherProfile,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Image.asset(AppImages.cyberNotice),
          Divider(color: AppColors.lightGrey, thickness: 1),

          //! Menu without GridView
          TeacherMenuWidget(),
        ],
      ),
    );
  }
}
