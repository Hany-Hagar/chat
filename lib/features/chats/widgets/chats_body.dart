import 'chats_friends.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/features/friends/manager/friends_cubit.dart';
import '../../../core/features/friends/manager/friends_states.dart';

class ChatsBody extends StatelessWidget {
  const ChatsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<FriendsCubit, FriendsStates>(
          builder: (context, state) => ChatsFriends(),
        ),
        SizedBox(height: 10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomText(
            text: "Chats",
            size: 24.sp,
            type: Type.overMedium,
            opacity: FontOpacity.medium,
          ),
        ),
      ],
    );
  }
}
