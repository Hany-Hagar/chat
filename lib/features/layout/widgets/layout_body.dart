import '../manager/layout_cubit.dart';
import 'package:flutter/material.dart';
import '../../chats/views/chats_view.dart';
import '../../explore/presentation/pages/views/explore_view.dart';
import '../../requests/presentation/pages/views/requests_view.dart';

class LayoutBody extends StatelessWidget {
  const LayoutBody({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = LayoutCubit.get(context);

    return PageView(
      controller: cubit.pageController,
      onPageChanged: cubit.onPageChanged,
      physics: const BouncingScrollPhysics(),
      children: const [
        ChatsView(),
        Center(child: Text("Status")),
        ExploreView(),
        RequestsView(),
      ],
    );
  }
}
