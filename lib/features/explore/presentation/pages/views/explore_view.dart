import '../widgets/explore_body.dart';
import 'package:flutter/material.dart';
import '../../manager/explores_cubit.dart';
import '../../../../../generated/l10n.dart';
import '../../manager/explores_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../layout/widgets/layout_top.dart';
import '../../../../../core/di/server_locator.dart';
import '../../../../../core/services/snack_bar_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/custom_background.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<ExploresCubit>()..fetchExploreUsers(),
      child: RefreshIndicator(
        onRefresh: () async {
          await getIt<ExploresCubit>().refreshFetchExploreUsers();
        },
        child: BlocListener<ExploresCubit, ExploresStates>(
          listener: (context, state) async {
            var s = S.of(context);
            if (state is ExploreFailureState) {
              SnackBarService.failure(context: context, message: state.message);
            }

            if (state is SendFriendRequestSuccessState) {
              SnackBarService.success(
                context: context,
                message: "A friend request has been sent",
              );
            }
            if (state is CancelFriendRequestSuccessState) {
              SnackBarService.success(
                context: context,
                message: "Cancelled friend request successfully",
              );
            }
            if (state is AcceptFriendRequestSuccessState) {
              SnackBarService.success(
                context: context,
                message: s.friendRequestAccepted,
              );
            }
          },
          child: BackGround(
            top: LayoutTop(),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ExploreBody(),
            ),
          ),
        ),
      ),
    );
  }
}
