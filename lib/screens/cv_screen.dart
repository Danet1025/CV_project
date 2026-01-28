import 'package:flutter/material.dart';
import '../widgets/skill_bar.dart';
import '../widgets/section_title.dart';

class CVScreen extends StatelessWidget {
  const CVScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 249, 249),
      appBar: AppBar(
    title: const Text('My Curriculum Vitae'),
    backgroundColor: const Color.fromARGB(255, 42, 98, 105),
    iconTheme: const IconThemeData(color: Color.fromARGB(255, 255, 255, 248)),
    titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20),
  ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: const [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/profile.1.jpg'),
                ),
                SizedBox(height: 10),
                Text(
                  'YOEM DANET',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text('Telecommunitcation and Networks Engineering Student'),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const SectionTitle(title: 'About Me'),
          const Text(
            'I am a fourth-year student in department oftelecommunications and network engineering at ITC. '
            'I am activelyseeking an internship opportunity to apply and expand myknowledge. '
            'I have a strong interest in Electronics and Networking,supported by hands-on experience '
            'with electronic hardware, Arduino,and network-related courses.',
          ),

          const SectionTitle(title: 'Education'),
          const Text(
            'Graduated Bac II at Baray High School (2021 – 2022)\nBachelor Degree of '
            'Telecommunications and Networking at Institute of Technology of Cambodia (2022 – Present)',
          ),

          const SectionTitle(title: 'Languages'),

          LanguagePercent(
            language: 'English',
            percent: 85,
            note: 'Technical & daily communication',
          ),

          LanguagePercent(
            language: 'Khmer',
            percent: 100,
            note: 'Native language',
          ),

          const SectionTitle(title: 'Skills'),
          const SkillBar(skill: 'Microsoft Office', level: 0.8),
          const SkillBar(skill: 'Programming(C++, OOP, Flutter, Dart)', level: 0.7),
          const SkillBar(skill: 'Arduino', level: 0.7),
          const SkillBar(skill: 'Cisco Packet Tracer', level: 0.7),
          const SkillBar(skill: 'Circuit Analysis', level: 0.8),

          const SectionTitle(title: 'Work Experience'),
          ExperienceCard(
            title: 'Arduino Training Project',
            company: 'Fab Lab (ITC)',
            year: '2024',
            points: [
              'Completed short course on Arduino microcontroller development.',
              'Developed a Smart Attendance System using ID card scanning.',
            ],
          ),

          ExperienceCard(
            title: 'Huawei ICT Competition',
            company: 'Network Track',
            year: '2024',
            points: [
              'Completed networking modules including routing, switching, and security.',
              'Represented institution in national Huawei ICT Competition.',
            ],
          ),

          ExperienceCard(
            title: 'Internship',
            company: 'Obekam Electricity',
            year: '2025',
            points: [
              'Gained hands-on experience in SCADA and network operations.',
              'Worked on fiber optic configuration and telecommunication systems.',
              'Prepared internship report on IP Phone systems and PABX integration.',
            ],
          ),

          // const SectionTitle(title: 'Projects'),
          // Card(
          //   child: ListTile(
          //     title: const Text('CV App'),
          //     subtitle: const Text('Flutter, Dart'),
          //     trailing: const Icon(Icons.arrow_forward),
          //   ),
          // ),

          const SectionTitle(title: 'Contact'),
          const Text('📞 +885 61 959 061'),
          const Text('📧 yoemdanet@gmail.com'),
          const Text('🔗 github.com/Danet1025'),
        ],
      ),
    
    
    );
  }
}

class   LanguagePercent extends StatelessWidget {
  final String language;
  final int percent;
  final String note;

  const LanguagePercent({
    super.key,
    required this.language,
    required this.percent,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$language - $note'),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: percent / 100,
            minHeight: 8,
          ),
        ],
      ),
    );
  }
}

 

class   ExperienceCard extends StatelessWidget {
  final String title;
  final String company;
  final String year;
  final List<String> points;

  const ExperienceCard({
    super.key,
    required this.title,
    required this.company,
    required this.year,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$title, $company ($year)',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            ...points.map((point) => Text('• $point')).toList(),
          ],
        ),
      ),
    );
  }
}
