import 'package:flutter/material.dart';

class ContextAwareChatButton extends StatelessWidget {
  final String context;
  final String contextType; // 'major', 'university'
  final String contextName;
  final VoidCallback onTap;

  const ContextAwareChatButton({
    super.key,
    required this.context,
    required this.contextType,
    required this.contextName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: onTap,
      icon: const Icon(Icons.smart_toy_rounded),
      label: const Text('Ask AI'),
      backgroundColor: Colors.purple.shade700,
      foregroundColor: Colors.white,
      tooltip: 'Ask questions about $contextName',
    );
  }
}

/// Section widget that appears in major/university detail screens
class AskAISection extends StatelessWidget {
  final String title;
  final String description;
  final String contextName;
  final String contextType;
  final VoidCallback onAskTap;

  const AskAISection({
    super.key,
    required this.title,
    required this.description,
    required this.contextName,
    required this.contextType,
    required this.onAskTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade50, Colors.purple.shade100],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purple.shade200),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.smart_toy_rounded,
                color: Colors.purple.shade700,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'Ask AI About $contextName',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Have questions about this $contextType? Our AI assistant can help you explore more details, compare options, and answer any questions you have.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.purple.shade700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onAskTap,
              icon: const Icon(Icons.send_rounded),
              label: const Text('Start Conversation'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade700,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pre-filled chat prompt for context-aware questions
class ContextualChatPrompt {
  final String type; // 'major' or 'university'
  final String name;
  final Map<String, dynamic> contextData;

  ContextualChatPrompt({
    required this.type,
    required this.name,
    required this.contextData,
  });

  /// Generate initial message suggestion based on context
  String getSuggestedMessage() {
    if (type == 'major') {
      return '''Tell me more about $name major - what are the career prospects, required skills, and job opportunities?''';
    } else if (type == 'university') {
      return '''I want to know about studying at $name - what programs do they offer, campus facilities, and admission requirements?''';
    }
    return 'I have questions about $name';
  }

  /// Get quick question suggestions for this context
  List<String> getQuickSuggestions() {
    if (type == 'major') {
      return [
        'What are the career paths for $name?',
        'What skills are needed for $name?',
        'How long does a $name degree take?',
        'Compare $name with similar majors',
      ];
    } else if (type == 'university') {
      return [
        'What programs does $name offer?',
        'How do I apply to $name?',
        'What are the facilities at $name?',
        'Compare $name with other universities',
      ];
    }
    return [];
  }

  /// Initial system message for the AI
  String getContextSystemMessage() {
    if (type == 'major') {
      return '''The user is asking about the $name major. 
      Major Details: ${contextData.toString()}
      Help them understand this major, its career prospects, required skills, and how it compares to other programs.''';
    } else if (type == 'university') {
      return '''The user is asking about $name university.
      University Details: ${contextData.toString()}
      Help them understand this university, its programs, facilities, admission process, and how it compares to other Palestinian universities.''';
    }
    return 'Help the user with their educational questions.';
  }
}
