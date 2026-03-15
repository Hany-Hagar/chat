import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/explore_user_body.dart';
import '../../../data/models/explore_model.dart';
import '../../../../../core/widgets/custom_background.dart';

class ExploreUserView extends StatelessWidget {
  final ExploreModel user;
  const ExploreUserView({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return BackGround(
      body: Stack(
        alignment: AlignmentDirectional.topStart,
        children: [
          SingleChildScrollView(child: ExploreUserBody(user: user)),
          const _Top(),
        ],
      ),
    );
  }
}

class _Top extends StatelessWidget {
  const _Top();

  @override
  Widget build(BuildContext context) {
    var top = MediaQuery.of(context).padding.top;
    return Padding(
      padding: EdgeInsetsDirectional.only(top: top + 16.h, start: 16.w),
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Icon(
          Icons.arrow_back_ios_new_outlined,
          size: 26.sp,
          color: Colors.amber,
          //color: Theme.of(context).hintColor,
        ),
      ),
    );
  }
}
