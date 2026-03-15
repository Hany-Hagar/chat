import '../views/chat_view.dart';
import '../../../generated/l10n.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/empty.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/utils/navigator_methods.dart';
import '../../../core/widgets/custom_friend_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/features/friends/manager/friends_cubit.dart';
import '../../../core/features/friends/manager/friends_states.dart';
import '../../../core/features/friends/data/models/friend_model.dart';

class ChatsFriends extends StatelessWidget {
  const ChatsFriends({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsCubit, FriendsStates>(
      builder: (context, state) {
        if (state is FriendsLoadingState) {
          return const _Loading();
        } else {
          var cubit = FriendsCubit.get(context);
          var isSearching = cubit.isSearching;
          var friends = isSearching ? cubit.searchResults : cubit.friends;
          return _Body(isSearching: isSearching, friends: friends);
        }
      },
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    var friends = List.generate(5, (index) => FriendModel.loading());
    return Skeletonizer(child: _Body(isSearching: false, friends: friends));
  }
}

class _Body extends StatelessWidget {
  final bool isSearching;
  final List<FriendModel> friends;
  const _Body({required this.isSearching, required this.friends});

  @override
  Widget build(BuildContext context) {
    var s = S.of(context);
    if (friends.isEmpty) {
      return Empty(
        isSearching: isSearching,
        imagePath: 'assets/images/empty_users.png',
        message: s.exploreEmpty,
        searchMessage: s.exploreEmptySearch,
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          height: friends.isEmpty ? 0 : 130.h,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: friends.length,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {},
                child: _Item(friend: friends[index]),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(width: 15.w);
            },
          ),
        ),
      ],
    );
  }
}

class _Item extends StatelessWidget {
  final FriendModel friend;
  const _Item({required this.friend});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        NavTo.push(
          context: context,
          nextPage: ChatView(friend: friend),
        );
      },
      child: Container(
        width: size.width * 0.22,
        decoration: BoxDecoration(color: Colors.transparent),
        child: Column(
          children: [
            SizedBox(height: 10.h),
            CustomFriendImage(profileImage: friend.profileImage, radius: 40.r),
            SizedBox(height: 5.h),
            Expanded(
              child: CustomText(
                text: friend.username,
                size: 20.sp,
                type: Type.overMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
