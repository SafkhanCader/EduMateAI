import 'dart:async';
import 'package:flutter/material.dart';

class GCSEEnglishPage extends StatefulWidget {
  static const String routeName = '/gcse-english';

  const GCSEEnglishPage({super.key});

  @override
  State<GCSEEnglishPage> createState() => _GCSEEnglishPageState();
}

class _GCSEEnglishPageState extends State<GCSEEnglishPage> {
  final _formKey = GlobalKey<FormState>();

  final List<TextEditingController> q1Controllers = List.generate(4, (_) => TextEditingController());
  final TextEditingController q2Controller = TextEditingController();
  final TextEditingController q3Controller = TextEditingController();
  final TextEditingController q4Controller = TextEditingController();
  final TextEditingController q5Controller = TextEditingController();

  late Timer _timer;
  Duration _remainingTime = const Duration(hours: 1, minutes: 45);

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime.inSeconds == 0) {
        timer.cancel();
        _showTimeUpDialog();
      } else {
        setState(() {
          _remainingTime -= const Duration(seconds: 1);
        });
      }
    });
  }

  void _showTimeUpDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Time is up!'),
        content: const Text('The allotted time for the exam has ended. Please submit your answers now.'),
        actions: [
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.of(context).pop(),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    for (var controller in q1Controllers) {
      controller.dispose();
    }
    q2Controller.dispose();
    q3Controller.dispose();
    q4Controller.dispose();
    q5Controller.dispose();
    _timer.cancel();
    super.dispose();
  }

  void _submitAnswers() {
    if (_formKey.currentState!.validate()) {
      _timer.cancel();
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Answers Submitted'),
          content: const Text('Your answers have been submitted successfully.'),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      );
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hours = duration.inHours;
    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final headingStyle = theme.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold);
    final subHeadingStyle = theme.textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600);
    final normalTextStyle = theme.textTheme.bodyMedium;


    return Scaffold(
      appBar: AppBar(
        title: const Text('GCSE English - Jamaica Inn'),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            child: Row(
              children: [
                const Icon(Icons.timer, size: 20),
                const SizedBox(width: 6),
                Text(
                  _formatDuration(_remainingTime),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Scrollbar(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('GCSE ENGLISH LANGUAGE (8700)', style: headingStyle.copyWith(fontSize: 24)),
                const SizedBox(height: 8),
                Text(
                  'Paper 1: Explorations in Creative Reading and Writing\nTime allowed: 1 hour 45 minutes',
                  style: normalTextStyle?.copyWith(fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 20),

                Text(
                  'Materials:\n• Source A – printed within the question paper.',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 12),

                Text(
                  'Instructions:\n'
                  '• Answer all questions.\n'
                  '• Use black ink or black ball-point pen.\n'
                  '• Fill in the boxes on this page.\n'
                  '• You must answer the questions in the spaces provided.\n'
                  '• Do not write outside the box around each page or on blank pages.\n'
                  '• Do all rough work in this book. Cross through any work you do not want to be marked.\n'
                  '• You must refer to the insert booklet provided.\n'
                  '• You must not use a dictionary.',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 12),

                Text(
                  'Information:\n'
                  '• The marks for questions are shown in brackets.\n'
                  '• The maximum mark of this paper is 80.\n'
                  '• There are 40 marks for Section A and 40 marks for Section B.\n'
                  '• You are reminded of the need for good English and clear presentation in your answers.\n'
                  '• You will be assessed on the quality of your reading in Section A.\n'
                  '• You will be assessed on the quality of your writing in Section B.',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 12),

                Text(
                  'Advice:\n'
                  '• You are advised to spend about 15 minutes reading through the source and all five questions you have to answer.\n'
                  '• You should make sure you leave sufficient time to check your answers.',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 30),

                Text('Source A: Jamaica Inn by Daphne du Maurier', style: headingStyle),
                const SizedBox(height: 10),
                Text(
                  '(Insert the full Jamaica Inn extract here, as it is too long to display inline.)',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 30),

                Text('Section A: Reading', style: headingStyle),
                Text(
                  '''It was a cold grey day in late November. The weather had changed overnight, when a backing wind brought a granite sky and a mizzling rain with it, and although it was now only a little after two o’clock in the afternoon the pallor of a winter evening seemed to have closed upon the hills, cloaking them in mist. It would be dark by four. The air was clammy cold, and for all the tightly closed windows it penetrated the interior of the coach. The leather seats felt damp to the hands, and there must have been a small crack in the roof, because now and again little drips of rain fell softly through, smudging the leather and leaving a dark-blue stain like a splodge of ink.
                      
                      The wind came in gusts, at times shaking the coach as it travelled round the bend of the road, and in the exposed places on the high ground it blew with such force that the whole body of the coach trembled and swayed, rocking between the high wheels like a drunken man.

                      The driver, muffled in a greatcoat to his ears, bent almost double in his seat in a faint endeavour to gain shelter from his own shoulders, while the dispirited horses plodded sullenly to his command, too broken by the wind and the rain to feel the whip that now and again cracked above their heads, while it swung between the numb fingers of the driver.

                      The wheels of the coach creaked and groaned as they sank into the ruts on the road, and sometimes they flung up the soft spattered mud against the windows, where it mingled with the constant driving rain, and whatever view there might have been of the countryside was hopelessly obscured.

                      The few passengers huddled together for warmth, exclaiming in unison when the coach sank into a heavier rut than usual, and one old fellow, who had kept up a constant complaint ever since he had joined the coach at Truro, rose from his seat in a fury; and, fumbling with the window-sash, let the window down with a crash, bringing a shower of rain upon himself and his fellow-passengers. He thrust his head out and shouted up to the driver, cursing him in a high petulant voice for a rogue and a murderer; that they would all be dead before they reached Bodmin if he persisted in driving at breakneck speed; they had no breath left in their bodies as it was, and he for one would never travel by coach again.

                      Whether the driver heard him or not was uncertain: it seemed more likely that the stream of reproaches was carried away in the wind, for the old fellow, after waiting a moment, put up the window again, having thoroughly chilled the interior of the coach, and, settling himself once more in his corner, wrapped his blanket about his knees and muttered in his beard.

                      His nearest neighbour, a jovial, red-faced woman in a blue cloak, sighed heavily, in sympathy, and, with a wink to anyone who might be looking and a jerk of her head towards the old man, she remarked for at least the twentieth time that it was the dirtiest night she ever remembered, and she had known some; that it was proper old weather and no mistaking it for summer this time; and, burrowing into the depths of a large basket, she brought out a great hunk of cake and plunged into it with strong white teeth.

                      Mary Yellan sat in the opposite corner, where the trickle of rain oozed through the crack in the roof. Sometimes a cold drip of moisture fell upon her shoulder, which she brushed away with impatient fingers.

                      She sat with her chin cupped in her hands, her eyes fixed on the window splashed with mud and rain, hoping with a sort of desperate interest that some ray of light would break the heavy blanket of sky, and but a momentary trace of that lost blue heaven that had mantled Helford yesterday shine for an instant as a forerunner of fortune.''',
                  style: normalTextStyle?.copyWith(fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 20),

                // Question 1
                Text('Question 01 (4 marks)', style: subHeadingStyle),
                const SizedBox(height: 6),
                Text(
                  'Read again the first part of the source, lines 1 to 7.\nList four things from this part of the text about the weather in Cornwall.',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 12),
                ...List.generate(4, (i) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TextFormField(
                      controller: q1Controllers[i],
                      decoration: InputDecoration(
                        labelText: 'Answer ${i + 1}',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? 'Please enter answer ${i + 1}' : null,
                    ),
                  );
                }),

                const SizedBox(height: 20),

                // Question 2
                Text('Question 02 (8 marks)', style: subHeadingStyle),
                const SizedBox(height: 6),
                Text(
                  'How does the writer use language to describe the effects of the weather?\n'
                  'Include:\n• Words and phrases\n• Language features and techniques\n• Sentence forms',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: q2Controller,
                  maxLines: 6,
                  decoration: InputDecoration(
                    labelText: 'Your response',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Please enter your answer' : null,
                ),

                const SizedBox(height: 30),

                // Question 3
                Text('Question 03 (8 marks)', style: subHeadingStyle),
                const SizedBox(height: 6),
                Text(
                  'How has the writer structured the text to interest the reader?\n'
                  'Consider:\n• Focus at the beginning\n• Changes in focus\n• Structural features',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: q3Controller,
                  maxLines: 6,
                  decoration: InputDecoration(
                    labelText: 'Your response',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Please enter your answer' : null,
                ),

                const SizedBox(height: 30),

                // Question 4
                Text('Question 04 (20 marks)', style: subHeadingStyle),
                const SizedBox(height: 6),
                Text(
                  'To what extent do you agree with the student’s view that the writer brings the very different characters to life?\n'
                  'Include:\n• Your impressions\n• Writer’s techniques\n• Evidence from the text',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: q4Controller,
                  maxLines: 8,
                  decoration: InputDecoration(
                    labelText: 'Your response',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Please enter your answer' : null,
                ),

                const SizedBox(height: 40),

                // Section B - Writing
                Text('Section B: Writing', style: headingStyle),
                const SizedBox(height: 8),
                Text(
                  'You are advised to spend about 45 minutes on this section.\n'
                  'Write in full sentences.\n'
                  'You are reminded of the need to plan your answer.\n'
                  'You should leave enough time to check your work at the end.',
                  style: normalTextStyle?.copyWith(fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 15),

                Text(
                  'You are going to enter a creative writing competition.\n'
                  'Your entry will be judged by a panel of people of your own age.',
                  style: normalTextStyle,
                ),
                const SizedBox(height: 10),

                Text(
                  'Write a description suggested by this picture:\n'
                  'Write the opening part of a story about a place that is severely affected by the weather.',
                  style: subHeadingStyle,
                ),
                const SizedBox(height: 15),

                // Image placeholder box
                Center(
                  child: Container(
                    width: 320,
                    height: 200,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade200,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade400,
                          blurRadius: 4,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'Image goes here\n(Weather affected place)',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black54, fontSize: 16),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: q5Controller,
                  maxLines: 10,
                  decoration: InputDecoration(
                    labelText: 'Your creative writing response',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                    alignLabelWithHint: true,
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Please enter your writing response' : null,
                ),

                const SizedBox(height: 8),
                Text(
                  '[40 marks: 24 marks for content and organisation, 16 marks for technical accuracy]',
                  style: normalTextStyle?.copyWith(fontStyle: FontStyle.italic),
                ),

                const SizedBox(height: 40),
                Center(
                  child: ElevatedButton(
                    onPressed: _submitAnswers,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    child: const Text('Submit Answers'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
