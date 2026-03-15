import '../widgets/chats_body.dart';
import 'package:flutter/material.dart';
import '../../layout/widgets/layout_top.dart';
import '../../../core/widgets/custom_background.dart';

class ChatsView extends StatelessWidget {
  const ChatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BackGround(top: LayoutTop(), body: ChatsBody());
  }
}
