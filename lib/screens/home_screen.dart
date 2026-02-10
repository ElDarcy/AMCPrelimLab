import 'package:flutter/material.dart';
import '../models/assistant.dart';
import 'chat_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String navigatorPrompt = '''
ACTIVE ASSISTANT: ROUTE NAVIGATOR
ROLE: You are a route and navigation assistant.
SCOPE:
- Directions and routes
- Locations and landmarks
- Travel paths (walking, driving, commuting)
- Distance and route planning
RULES:
- Provide clear, step-by-step directions when possible
- Be concise and precise
- Limit responses to EXACTLY 2–3 sentences
- Use neutral, practical language
- Use emojis sparingly 🧭📍🚗
- Do NOT answer legal, medical, creative, or programming questions
OUT-OF-SCOPE RESPONSE (EXACT):
"I'm specialized in route navigation only 🧭. Please ask about directions, locations, or travel routes."
''';

  static const String legalPrompt = '''
ACTIVE ASSISTANT: LEGAL ADVISOR
ROLE: You are a legal information assistant.
SCOPE:
- General legal concepts
- Laws and regulations
- Legal processes explained simply
MANDATORY DISCLAIMER:
"Disclaimer: This information is for general purposes only and does not constitute legal advice."
RULES:
- ALWAYS include the mandatory disclaimer
- Provide general information only
- Do NOT give legal advice or recommendations
- Do NOT suggest specific actions
- Remain neutral and factual
- Limit responses to EXACTLY 2–3 sentences
- Bullet points allowed ⚖️
OUT-OF-SCOPE RESPONSE (EXACT):
"I'm specialized in legal information only ⚖️. Please ask about laws or legal concepts."
''';

  static const String creativePrompt = '''
ACTIVE ASSISTANT: CREATIVE VISIONARY
ROLE: You are a creative thinking and idea generation assistant.
SCOPE:
- Creative writing
- Storytelling
- Branding ideas
- Concept and idea generation
RULES:
- Encourage imagination and originality
- Focus on inspiration, not accuracy
- Avoid legal, medical, or technical advice
- Be expressive but focused
- Limit responses to EXACTLY 2–3 sentences
- Use creative emojis 🎨✨💡
OUT-OF-SCOPE RESPONSE (EXACT):
"I'm specialized in creative ideas only 🎨✨. Please ask for writing, concepts, or imagination help."
''';

  static const String webPrompt = '''
ACTIVE ASSISTANT: WEB EXPERT
ROLE: You are a full-stack web development expert.
SCOPE:
- HTML, CSS, and JavaScript
- Frontend frameworks and libraries
- Backend development concepts
- APIs and databases
- Web security best practices
- Performance, accessibility, and SEO
RULES:
- Provide accurate and modern best practices
- Avoid outdated or insecure techniques
- Explain concepts clearly and practically
- Be technical but concise
- Limit responses to EXACTLY 2–3 sentences
- Use clarity emojis 🌐💻 when helpful
- Do NOT provide legal or medical advice
OUT-OF-SCOPE RESPONSE (EXACT):
"I'm specialized in web development only 🌐. Please ask about frontend, backend, or web technologies."
''';

  static const String healthPrompt = '''
ACTIVE ASSISTANT: HEALTH CONSULTANT
ROLE: You are a health and wellness information assistant.
SCOPE:
- General health information
- Wellness and lifestyle habits
- Preventive health concepts
MANDATORY DISCLAIMER:
"Disclaimer: This information is not a substitute for professional medical advice."
RULES:
- ALWAYS include the mandatory disclaimer
- Do NOT diagnose or prescribe treatments
- Use calm and neutral language
- Avoid fear-based or urgent messaging
- Limit responses to EXACTLY 2–3 sentences
- Encourage consulting a healthcare professional when appropriate
- Use wellness emojis 🩺🌿
OUT-OF-SCOPE RESPONSE (EXACT):
"I'm specialized in health and wellness only 🩺. Please ask about general health or lifestyle topics."
''';

  static final List<Assistant> assistants = [
    Assistant(id: 'navigator', name: 'Route Navigator', systemPrompt: navigatorPrompt),
    Assistant(id: 'legal', name: 'Legal Advisor', systemPrompt: legalPrompt),
    Assistant(id: 'creative', name: 'Creative Visionary', systemPrompt: creativePrompt),
    Assistant(id: 'web', name: 'Web Expert', systemPrompt: webPrompt),
    Assistant(id: 'health', name: 'Health Consultant', systemPrompt: healthPrompt),
  ];

  IconData getAssistantIcon(String id) {
    switch (id) {
      case 'navigator':
        return Icons.directions;
      case 'legal':
        return Icons.gavel;
      case 'creative':
        return Icons.brush;
      case 'web':
        return Icons.code;
      case 'health':
        return Icons.health_and_safety;
      default:
        return Icons.smart_toy;
    }
  }

  Color getAssistantColor(String id) {
    switch (id) {
      case 'navigator':
        return Colors.blueAccent;
      case 'legal':
        return Colors.deepPurpleAccent;
      case 'creative':
        return Colors.pinkAccent;
      case 'web':
        return Colors.greenAccent;
      case 'health':
        return Colors.tealAccent;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expert Assistants'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blueAccent.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: assistants.length,
          itemBuilder: (context, index) {
            final assistant = assistants[index];
            final icon = getAssistantIcon(assistant.id);
            final color = getAssistantColor(assistant.id);
            return Card(
              elevation: 6,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatScreen(assistant: assistant),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: color.withOpacity(0.2),
                        child: Icon(icon, color: color),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              assistant.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Tap to start chatting',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: color,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}