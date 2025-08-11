import 'package:flutter/material.dart';
import 'chat_screen.dart';
import '../ai_ask.dart';
//import 'science_page.dart';
import 'package:my_app_2/ui/science/science_page.dart';
import 'profile_page.dart'; // Import at top
import 'flashcards_page.dart';
import 'package:my_app_2/ui/test/test_page.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentHour = DateTime.now().hour;
    String greeting = 'Welcome back!';
    if (currentHour < 12) {
      greeting = 'Good morning!';
    } else if (currentHour < 17) {
      greeting = 'Good afternoon!';
    } else {
      greeting = 'Good evening!';
    }

    return Scaffold(
      appBar: AppBar(title: const Text('EduMateAI Dashboard')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.chat),
                  label: const Text('Chat with FihaAI'),
                  onPressed: () => Navigator.pushNamed(context, ChatScreen.routeName),
                ),
                const SizedBox(height: 4),
                const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Text(
                    'Get instant help on any topic from EduMateAI.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.question_answer),
                  label: const Text('Ask a Question'),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AIAskWidget()),
                  ),
                ),
                const SizedBox(height: 4),
                const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Text(
                    'Type a specific question and get detailed answers.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Scan Question'),
                  onPressed: () {
                    
                  },
                ),
                const SizedBox(height: 4),
                const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Text(
                    'Snap a photo of a question to get help from AI.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.fact_check),
                  label: const Text('Take a Test'),
                  onPressed: () => Navigator.pushNamed(context, TestPage.routeName),
                ),
                const SizedBox(height: 4),
                const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Text(
                    'Type a specific question and get detailed answers.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
              const SizedBox(height: 24),

              Text(
                '$greeting 👋',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.lightbulb_outline, color: Colors.teal),
                  title: const Text('Tip of the Day'),
                  subtitle: const Text('Try summarizing what you learned out loud.'),
                ),
              ),
              const SizedBox(height: 12),

              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.flag, color: Colors.teal),
                  title: const Text('Your Goal'),
                  subtitle: const Text('Complete 3 flashcards today.'),
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Your flashcards & progress here',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.teal),
                ),
                alignment: Alignment.center,
                child: const Text('Flashcard Preview Area'),
              ),
              const SizedBox(height: 24),

              const Text(
                'Latest AI Suggestions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.auto_fix_high),
                title: const Text('Practice 5 math questions'),
                subtitle: const Text('Recommended: Algebra review.'),
              ),
              ListTile(
                leading: const Icon(Icons.bookmark_added),
                title: const Text('Read: Climate Change Basics'),
                subtitle: const Text('Based on your interest in Geography.'),
              ),
              const SizedBox(height: 24),

              const Text(
                'Your Weekly Progress',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: 0.6,
                minHeight: 10,
                backgroundColor: Colors.grey.shade300,
                color: Colors.teal,
              ),
              const SizedBox(height: 8),
              const Text('3 out of 5 sessions completed'),
              const SizedBox(height: 24),

              Card(
                color: Colors.teal.shade100,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    '"Learning never exhausts the mind." – Leonardo da Vinci',
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // ✅ UK Course Modules Section
              const Text(
                'Explore UK Curriculum Courses',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // GCSE
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.school, color: Colors.indigo),
                  title: const Text('GCSE Science'),
                  subtitle: const Text('Biology, Chemistry, Physics'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Navigator.pushNamed(context, SciencePage.routeName),

                ),
              ),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.calculate, color: Colors.green),
                  title: const Text('GCSE Maths'),
                  subtitle: const Text('Foundation & Higher tiers'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {/* Navigate or show course */},
                ),
              ),

              // A-Level
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.psychology, color: Colors.deepOrange),
                  title: const Text('A-Level Psychology'),
                  subtitle: const Text('Memory, Attachment, Research methods'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {/* Navigate or show course */},
                ),
              ),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.history_edu, color: Colors.blueGrey),
                  title: const Text('A-Level History'),
                  subtitle: const Text('British Empire, Cold War'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {/* Navigate or show course */},
                ),
              ),

              // Engineering
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.settings, color: Colors.purple),
                  title: const Text('Intro to Engineering'),
                  subtitle: const Text('Mechanical, Electrical, Civil basics'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {/* Navigate or show course */},
                ),
              ),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.electrical_services, color: Colors.teal),
                  title: const Text('BTEC Engineering Modules'),
                  subtitle: const Text('Materials, CAD, Electronics'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {/* Navigate or show course */},
                ),
              ),

              const SizedBox(height: 60), // Space for bottom nav
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, ChatScreen.routeName);
              break;
            case 1:
              Navigator.pushNamed(context, FlashcardsPage.routeName);
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfilePage(username: 'UsernameHere'),
                ),
              );
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Flashcards'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
