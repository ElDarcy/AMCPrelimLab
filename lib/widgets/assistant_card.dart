import 'package:flutter/material.dart';
import '../models/assistant.dart';

class AssistantCard extends StatelessWidget {
  final Assistant assistant;
  final VoidCallback onTap;

  const AssistantCard({
    super.key,
    required this.assistant,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.smart_toy),
        title: Text(assistant.name),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}