// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'explore_user_mutual_friends.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../core/widgets/cover.dart';
import '../../../data/models/explore_model.dart';
import '../../../../../core/widgets/m_button.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../data/models/mutual_friend_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/custom_friend_image.dart';

class ExploreUserBody extends StatelessWidget {
  final ExploreModel user;
  const ExploreUserBody({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    var profileRadius = 95.r;
    return Column(
      children: [
        _Image(user: user, profileRadius: profileRadius),
        SizedBox(height: profileRadius),
        CustomText(size: 26.sp, text: user.username, type: Type.overMedium),
        CustomText(
          size: 20.sp,
          text: user.email,
          type: Type.overMedium,
          opacity: FontOpacity.medium,
        ),
        SizedBox(height: 20.h),
        const _Actions(),
        SizedBox(height: 20.h),
        const _NotFriends(),
        SizedBox(height: 20.h),
        _MutualFriends(mutualFriends: user.mutualFriends),
      ],
    );
  }
}

class _Image extends StatelessWidget {
  final double profileRadius;
  final ExploreModel user;
  const _Image({required this.user, required this.profileRadius});

  @override
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Cover(imageUrl: user.profileImage),

        Positioned(
          bottom: -profileRadius + 15.h,
          child: CustomFriendImage(
            profileImage: user.profileImage,
            radius: profileRadius,
          ),
        ),
      ],
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        spacing: 10.w,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: MButton(
              onPressed: () {},
              icon: Icons.person_add,
              text: 'Add Friend',
              color: Theme.of(context).primaryColor,
            ),
          ),
          Expanded(
            child: MButton(
              onPressed: () {},
              icon: CupertinoIcons.chat_bubble_fill,
              text: 'Message',
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotFriends extends StatelessWidget {
  const _NotFriends();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          SizedBox(width: double.infinity, height: 20.h),
          Stack(
            alignment: AlignmentDirectional.bottomEnd,
            children: [
              CircleAvatar(
                radius: 50.r,
                backgroundColor: Colors.grey[200],
                child: Icon(Icons.person, size: 50.r, color: Colors.grey),
              ),
              CircleAvatar(
                radius: 20.r,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                child: CustomText(text: "🔒", size: 25.sp, type: Type.medium),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          CustomText(
            text: 'لستم أصدقاء بعد',
            size: 20.sp,
            type: Type.overMedium,
            opacity: FontOpacity.medium,
          ),
          CustomText(
            text: "يمكنك إرسال طلب صداقة لبدء المحادثة",
            size: 20.sp,
            type: Type.medium,
            opacity: FontOpacity.overLow,
          ),
          SizedBox(width: double.infinity, height: 20.h),
        ],
      ),
    );
  }
}

class _MutualFriends extends StatelessWidget {
  final List<MutualFriendModel> mutualFriends;
  const _MutualFriends({required this.mutualFriends});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 14.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              CustomText(
                text: S.of(context).mutualFriends,
                size: 20.sp,
                type: Type.overMedium,
                opacity: FontOpacity.medium,
              ),
              SizedBox(width: 10.w),
              CustomText(
                text: "(${mutualFriends.length})",
                size: 20.sp,
                type: Type.overMedium,
                opacity: FontOpacity.medium,
              ),
            ],
          ),
        ),
        ExploreUserMutualFriends(mutualFriends: mutualFriends),
      ],
    );
  }
}
