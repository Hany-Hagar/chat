// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../../../core/widgets/m_button.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../const_data/api_const_data.dart';
import '../../../data/models/mutual_friend_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ExploreUserMutualFriends extends StatelessWidget {
  final List<MutualFriendModel> mutualFriends;
  const ExploreUserMutualFriends({super.key, required this.mutualFriends});

  @override
  Widget build(BuildContext context) {
    if (mutualFriends.isEmpty) {
      return Transform.translate(
        offset: Offset(0, -30.h),
        child: Image.asset(
          'assets/images/empty_users.png',
          width: MediaQuery.of(context).size.width * 0.5,
          fit: BoxFit.contain,
        ),
      );
    }
    return SizedBox(
      height: 260.h,
      child: ListView.separated(
        itemCount: mutualFriends.length,
        shrinkWrap: true,
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 5.h,
          bottom: 20.h,
        ),
        itemBuilder: (context, index) {
          return _Item(mutualFriend: mutualFriends[index]);
        },
        separatorBuilder: (context, index) => SizedBox(width: 10.w),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final MutualFriendModel mutualFriend;
  const _Item({required this.mutualFriend});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Container(
      width: size.width * 0.36,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        spacing: 10.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          _ItemTop(mutualFriend: mutualFriend),
          _ItemBody(mutualFriend: mutualFriend),
          _ItemEnd(mutualFriend: mutualFriend),
        ],
      ),
    );
  }
}

class _ItemTop extends StatelessWidget {
  final MutualFriendModel mutualFriend;
  const _ItemTop({required this.mutualFriend});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      height: 125.h,
      fit: BoxFit.fill,
      width: MediaQuery.of(context).size.width * 0.36,
      imageUrl: profileImageBaseUrl + (mutualFriend.profileImage ?? ""),
    );
  }
}

class _ItemBody extends StatelessWidget {
  final MutualFriendModel mutualFriend;
  const _ItemBody({required this.mutualFriend});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text: mutualFriend.username,
      size: 22.sp,
      type: Type.overMedium,
      maxLines: 2,
      textAlign: TextAlign.center,
      opacity: FontOpacity.overMedium,
    );
  }
}

class _ItemEnd extends StatelessWidget {
  final MutualFriendModel mutualFriend;
  const _ItemEnd({required this.mutualFriend});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: MButton(
        height: 50.h,
        icon: Icons.person_add,
        text: "Add",
        onPressed: () {},
        enableBorderColor: true,
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}
