import '../widgets/chat_body.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/custom_background.dart';
import '../../../core/features/friends/data/models/friend_model.dart';

class ChatView extends StatelessWidget {
  final FriendModel friend;
  const ChatView({super.key, required this.friend});

  @override
  Widget build(BuildContext context) {
    return BackGround(
      top: _Top(friend: friend),
      body: const SingleChildScrollView(child: ChatBody()),
    );
  }
}

class _Top extends StatelessWidget {
  final FriendModel friend;
  const _Top({required this.friend});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.amber,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        const CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage(
            "https://i.pinimg.com/736x/1c/8b/0e/1c8b0e5a9d2f3a7c9e4a1c6b1e5f3c.jpg",
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "John Doe",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Text(
                "Online",
                style: TextStyle(fontSize: 12, color: Colors.green),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
