import 'package:flutter/material.dart';

void main() => runApp(const BreakItApp());

const navy = Color(0xFF123B73);
const blue = Color(0xFF246BCE);
const paleBlue = Color(0xFFEAF3FF);
const ink = Color(0xFF172B4D);

class BreakItApp extends StatelessWidget {
  const BreakItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BREAK IT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: blue,
          primary: blue,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F9FE),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE4ECF6)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF6F9FE),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFDCE6F3)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFDCE6F3)),
          ),
        ),
      ),
      home: const MainShell(),
    );
  }
}

class Challenge {
  final String id;
  final String title;
  final String category;
  final String description;
  final String unit;
  final String difficulty;
  final int target;
  final IconData icon;

  const Challenge({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.unit,
    required this.difficulty,
    required this.target,
    required this.icon,
  });
}

class RecordSubmission {
  final String challengeTitle;
  final String user;
  final int score;
  final String evidence;
  final String status;
  final String reviewNote;

  const RecordSubmission({
    required this.challengeTitle,
    required this.user,
    required this.score,
    required this.evidence,
    required this.status,
    required this.reviewNote,
  });

  RecordSubmission copyWith({String? status, String? reviewNote}) =>
      RecordSubmission(
        challengeTitle: challengeTitle,
        user: user,
        score: score,
        evidence: evidence,
        status: status ?? this.status,
        reviewNote: reviewNote ?? this.reviewNote,
      );
}

const challenges = <Challenge>[
  Challenge(
    id: 'pushups',
    title: 'Push-up sprint',
    category: 'Fitness',
    description: 'Count strict-form push-ups completed in 60 seconds.',
    unit: 'push-ups',
    difficulty: 'Beginner',
    target: 30,
    icon: Icons.fitness_center,
  ),
  Challenge(
    id: 'cupstack',
    title: 'Cup stacking',
    category: 'Speed',
    description: 'Build and collapse a 3-6-3 cup stack as quickly as possible.',
    unit: 'seconds',
    difficulty: 'Intermediate',
    target: 15,
    icon: Icons.timer,
  ),
  Challenge(
    id: 'memory',
    title: 'Memory sequence',
    category: 'Mind',
    description: 'Repeat the longest sequence of digits shown without mistakes.',
    unit: 'digits',
    difficulty: 'Beginner',
    target: 8,
    icon: Icons.psychology_alt,
  ),
  Challenge(
    id: 'paperplanes',
    title: 'Paper plane distance',
    category: 'Creativity',
    description: 'Measure the straight-line flight distance of one paper plane.',
    unit: 'metres',
    difficulty: 'Beginner',
    target: 10,
    icon: Icons.flight,
  ),
  Challenge(
    id: 'dogtricks',
    title: 'Dog trick sequence',
    category: 'Pets',
    description: 'Record a trained dog completing three safe, familiar cues.',
    unit: 'cues',
    difficulty: 'Intermediate',
    target: 3,
    icon: Icons.pets,
  ),
  Challenge(
    id: 'build',
    title: 'Mini build challenge',
    category: 'Engineering',
    description: 'Build a freestanding structure and measure its height.',
    unit: 'centimetres',
    difficulty: 'Intermediate',
    target: 20,
    icon: Icons.precision_manufacturing,
  ),
];

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;
  String displayName = 'Record Seeker';
  final List<RecordSubmission> submissions = [];

  void addSubmission(RecordSubmission submission) {
    setState(() => submissions.insert(0, submission));
  }

  void updateSubmission(int index, String status, String note) {
    setState(() {
      submissions[index] =
          submissions[index].copyWith(status: status, reviewNote: note);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        submissions: submissions,
        onExplore: () => setState(() => selectedIndex = 1),
        onSubmit: () => setState(() => selectedIndex = 2),
      ),
      ExplorePage(onChoose: (challenge) {
        setState(() => selectedIndex = 2);
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => ChallengeSubmitPage(
            challenge: challenge,
            userName: displayName,
            onSubmit: addSubmission,
          ),
        ));
      }),
      SubmitPage(
        userName: displayName,
        onSubmit: addSubmission,
      ),
      LeaderboardPage(submissions: submissions),
      ProfilePage(
        name: displayName,
        submissions: submissions,
        onNameChanged: (value) => setState(() => displayName = value),
        onReview: updateSubmission,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.emoji_events, color: Colors.white, size: 21),
            ),
            const SizedBox(width: 10),
            const Text('BREAK IT', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.1)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('You are all caught up!')),
            ),
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline), selectedIcon: Icon(Icons.add_circle), label: 'Submit'),
          NavigationDestination(icon: Icon(Icons.leaderboard_outlined), selectedIcon: Icon(Icons.leaderboard), label: 'Ranks'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<RecordSubmission> submissions;
  final VoidCallback onExplore;
  final VoidCallback onSubmit;

  const HomePage({
    super.key,
    required this.submissions,
    required this.onExplore,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final approved = submissions.where((s) => s.status == 'Approved').length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF123B73), Color(0xFF2879DF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('CHALLENGE YOURSELF', style: TextStyle(color: Color(0xFFD6E8FF), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              const SizedBox(height: 9),
              const Text('Your next achievement\nstarts here.', style: TextStyle(color: Colors.white, fontSize: 27, height: 1.15, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              const Text('Discover challenges. Submit your best. Climb the ranks.', style: TextStyle(color: Colors.white70, height: 1.4)),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: navy),
                    onPressed: onExplore,
                    icon: const Icon(Icons.explore),
                    label: const Text('Explore challenges'),
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white70)),
                    onPressed: onSubmit,
                    icon: const Icon(Icons.upload),
                    label: const Text('Submit score'),
                  ),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            _StatCard(value: '${challenges.length}', label: 'Challenges', icon: Icons.bolt),
            const SizedBox(width: 10),
            _StatCard(value: '${submissions.length}', label: 'My attempts', icon: Icons.flag),
            const SizedBox(width: 10),
            _StatCard(value: '$approved', label: 'Approved', icon: Icons.verified),
          ],
        ),
        const SizedBox(height: 24),
        const SectionHeading(title: 'Popular challenges', action: 'View all'),
        const SizedBox(height: 10),
        ...challenges.take(3).map((challenge) => ChallengeTile(
          challenge: challenge,
          onTap: onExplore,
        )),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(backgroundColor: paleBlue, child: Icon(Icons.shield_outlined, color: blue)),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Fair play comes first', style: TextStyle(fontWeight: FontWeight.bold, color: ink)),
                      SizedBox(height: 3),
                      Text('Only reviewed submissions can appear as verified rankings.', style: TextStyle(color: Colors.black54, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  const _StatCard({required this.value, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 7),
        child: Column(
          children: [
            Icon(icon, color: blue, size: 20),
            const SizedBox(height: 7),
            Text(value, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: ink)),
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.black54)),
          ],
        ),
      ),
    ),
  );
}

class SectionHeading extends StatelessWidget {
  final String title;
  final String? action;
  const SectionHeading({super.key, required this.title, this.action});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink)),
      if (action != null) Text(action!, style: const TextStyle(color: blue, fontWeight: FontWeight.w600, fontSize: 12)),
    ],
  );
}

class ChallengeTile extends StatelessWidget {
  final Challenge challenge;
  final VoidCallback onTap;
  const ChallengeTile({super.key, required this.challenge, required this.onTap});

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 9),
    child: InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: paleBlue, borderRadius: BorderRadius.circular(14)),
              child: Icon(challenge.icon, color: blue, size: 25),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(challenge.title, style: const TextStyle(fontWeight: FontWeight.bold, color: ink)),
                const SizedBox(height: 3),
                Text('${challenge.category} • ${challenge.difficulty}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 4),
                Text(challenge.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: Colors.black54)),
              ]),
            ),
            const Icon(Icons.chevron_right, color: Colors.black38),
          ],
        ),
      ),
    ),
  );
}

class ExplorePage extends StatefulWidget {
  final ValueChanged<Challenge> onChoose;
  const ExplorePage({super.key, required this.onChoose});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String query = '';
  String category = 'All';
  final categories = const ['All', 'Fitness', 'Speed', 'Mind', 'Creativity', 'Pets', 'Engineering'];

  @override
  Widget build(BuildContext context) {
    final filtered = challenges.where((c) {
      final matchesQuery = c.title.toLowerCase().contains(query.toLowerCase()) ||
          c.description.toLowerCase().contains(query.toLowerCase());
      return matchesQuery && (category == 'All' || c.category == category);
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Explore challenges', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: ink)),
        const SizedBox(height: 5),
        const Text('Choose a measurable challenge and give it your best.', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 16),
        TextField(
          decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search challenges'),
          onChanged: (value) => setState(() => query = value),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 42,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: categories.map((c) => Padding(
              padding: const EdgeInsets.only(right: 7),
              child: ChoiceChip(
                label: Text(c),
                selected: category == c,
                onSelected: (_) => setState(() => category = c),
              ),
            )).toList(),
          ),
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          const Padding(padding: EdgeInsets.all(24), child: Center(child: Text('No matching challenges found.')))
        else
          ...filtered.map((c) => ChallengeTile(challenge: c, onTap: () => widget.onChoose(c))),
        const SizedBox(height: 10),
        const Text('Challenge catalogue is sample content for this prototype. Rules and records must be reviewed before public launch.', style: TextStyle(fontSize: 11, color: Colors.black45)),
      ],
    );
  }
}

class SubmitPage extends StatelessWidget {
  final String userName;
  final ValueChanged<RecordSubmission> onSubmit;
  const SubmitPage({super.key, required this.userName, required this.onSubmit});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text('Submit an achievement', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: ink)),
      const SizedBox(height: 6),
      const Text('Choose a challenge, enter your score and provide evidence.', style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 18),
      ...challenges.map((c) => ChallengeTile(
        challenge: c,
        onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => ChallengeSubmitPage(challenge: c, userName: userName, onSubmit: onSubmit),
        )),
      )),
    ],
  );
}

class ChallengeSubmitPage extends StatefulWidget {
  final Challenge challenge;
  final String userName;
  final ValueChanged<RecordSubmission> onSubmit;
  const ChallengeSubmitPage({
    super.key,
    required this.challenge,
    required this.userName,
    required this.onSubmit,
  });

  @override
  State<ChallengeSubmitPage> createState() => _ChallengeSubmitPageState();
}

class _ChallengeSubmitPageState extends State<ChallengeSubmitPage> {
  final scoreController = TextEditingController();
  final evidenceController = TextEditingController();
  bool prechecked = false;
  String precheckMessage = 'AI pre-check has not been run yet.';

  @override
  void dispose() {
    scoreController.dispose();
    evidenceController.dispose();
    super.dispose();
  }

  void runPrecheck() {
    final score = int.tryParse(scoreController.text.trim());
    final evidence = evidenceController.text.trim();
    if (score == null || score <= 0) {
      setState(() {
        prechecked = false;
        precheckMessage = 'Enter a positive whole-number score first.';
      });
      return;
    }
    if (evidence.isEmpty) {
      setState(() {
        prechecked = false;
        precheckMessage = 'Add an evidence link or description before pre-check.';
      });
      return;
    }
    final looksLikeUrl = evidence.startsWith('https://') || evidence.startsWith('http://');
    setState(() {
      prechecked = true;
      precheckMessage = looksLikeUrl
          ? 'Pre-check passed: score and evidence link are present. A reviewer must still inspect the evidence.'
          : 'Pre-check warning: evidence is text only. Add a shareable video/photo link for stronger review.';
    });
  }

  void submit() {
    final score = int.tryParse(scoreController.text.trim());
    final evidence = evidenceController.text.trim();
    if (score == null || score <= 0 || evidence.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid score and evidence before submitting.')),
      );
      return;
    }
    widget.onSubmit(RecordSubmission(
      challengeTitle: widget.challenge.title,
      user: widget.userName,
      score: score,
      evidence: evidence,
      status: 'Pending',
      reviewNote: prechecked
          ? 'AI-assisted pre-check completed. Human review required.'
          : 'Submitted without pre-check. Human review required.',
    ));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Submission saved in this prototype.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Submit record')),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(widget.challenge.category.toUpperCase(), style: const TextStyle(color: blue, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1)),
              const SizedBox(height: 5),
              Text(widget.challenge.title, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: ink)),
              const SizedBox(height: 8),
              Text(widget.challenge.description, style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 8),
              Text('Score unit: ${widget.challenge.unit}', style: const TextStyle(fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
        const SizedBox(height: 18),
        const Text('Your score', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 7),
        TextField(
          controller: scoreController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: 'Enter score (${widget.challenge.unit})'),
        ),
        const SizedBox(height: 14),
        const Text('Evidence link or description', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 7),
        TextField(
          controller: evidenceController,
          minLines: 3,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Paste a shareable video/photo URL or describe your evidence',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 8),
        const Text('Prototype note: evidence is not uploaded to a server yet. Use a shareable link for this demo.', style: TextStyle(fontSize: 11, color: Colors.black54)),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: runPrecheck,
          icon: const Icon(Icons.auto_awesome),
          label: const Text('Run AI-assisted pre-check'),
        ),
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(color: paleBlue, borderRadius: BorderRadius.circular(14)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.smart_toy_outlined, color: blue),
            const SizedBox(width: 9),
            Expanded(child: Text(precheckMessage, style: const TextStyle(fontSize: 12, color: ink))),
          ]),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: submit,
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          child: const Text('Submit for review'),
        ),
        const SizedBox(height: 10),
        const Text('AI pre-check is a demo rule-based check, not real AI verification. No submission becomes verified until a reviewer approves it.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black54)),
      ],
    ),
  );
}

class LeaderboardPage extends StatelessWidget {
  final List<RecordSubmission> submissions;
  const LeaderboardPage({super.key, required this.submissions});

  @override
  Widget build(BuildContext context) {
    final approved = submissions.where((s) => s.status == 'Approved').toList()
      ..sort((a, b) => b.score.compareTo(a.score));
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Global leaderboard', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: ink)),
        const SizedBox(height: 6),
        const Text('Only approved submissions appear in verified rankings.', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 18),
        if (approved.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(children: const [
                Icon(Icons.emoji_events_outlined, size: 48, color: blue),
                SizedBox(height: 10),
                Text('The leaderboard is waiting for its first verified record.', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: ink)),
                SizedBox(height: 5),
                Text('Submit a challenge and get it reviewed to appear here.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54, fontSize: 12)),
              ]),
            ),
          )
        else
          ...approved.asMap().entries.map((entry) => Card(
            child: ListTile(
              leading: CircleAvatar(backgroundColor: paleBlue, child: Text('${entry.key + 1}', style: const TextStyle(color: navy, fontWeight: FontWeight.bold))),
              title: Text(entry.value.user, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(entry.value.challengeTitle),
              trailing: Text('${entry.value.score}', style: const TextStyle(fontWeight: FontWeight.w800, color: blue, fontSize: 18)),
            ),
          )),
        const SizedBox(height: 12),
        const Text('This prototype uses local sample state. Global rankings require a shared backend and server-side score validation.', style: TextStyle(fontSize: 11, color: Colors.black54)),
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  final String name;
  final List<RecordSubmission> submissions;
  final ValueChanged<String> onNameChanged;
  final void Function(int, String, String) onReview;

  const ProfilePage({
    super.key,
    required this.name,
    required this.submissions,
    required this.onNameChanged,
    required this.onReview,
  });

  @override
  Widget build(BuildContext context) {
    final pending = submissions.where((s) => s.status == 'Pending').length;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('My profile', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: ink)),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(children: [
              const CircleAvatar(radius: 34, backgroundColor: paleBlue, child: Icon(Icons.person, size: 38, color: blue)),
              const SizedBox(height: 10),
              Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ink)),
              const Text('BREAK IT challenger', style: TextStyle(color: Colors.black54, fontSize: 12)),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () async {
                  final controller = TextEditingController(text: name);
                  final value = await showDialog<String>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Edit display name'),
                      content: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Your name')),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                        FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: const Text('Save')),
                      ],
                    ),
                  );
                  if (value != null && value.isNotEmpty) onNameChanged(value);
                },
                child: const Text('Edit display name'),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Row(children: [
          _StatCard(value: '${submissions.length}', label: 'Attempts', icon: Icons.flag),
          const SizedBox(width: 10),
          _StatCard(value: '$pending', label: 'Pending', icon: Icons.hourglass_top),
          const SizedBox(width: 10),
          _StatCard(value: '${submissions.where((s) => s.status == 'Approved').length}', label: 'Approved', icon: Icons.verified),
        ]),
        const SizedBox(height: 22),
        const SectionHeading(title: 'My submissions'),
        const SizedBox(height: 8),
        if (submissions.isEmpty)
          const Text('Your submitted challenges will appear here.', style: TextStyle(color: Colors.black54))
        else
          ...submissions.asMap().entries.map((entry) {
            final i = entry.key;
            final s = entry.value;
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(s.challengeTitle, style: const TextStyle(fontWeight: FontWeight.bold, color: ink))),
                    _StatusPill(status: s.status),
                  ]),
                  const SizedBox(height: 5),
                  Text('Score: ${s.score} • ${s.user}', style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  const SizedBox(height: 5),
                  Text(s.reviewNote, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                  if (s.status == 'Pending') ...[
                    const SizedBox(height: 10),
                    Wrap(spacing: 8, children: [
                      OutlinedButton(
                        onPressed: () => onReview(i, 'Approved', 'Demo reviewer approved this submission. This is local prototype data only.'),
                        child: const Text('Demo approve'),
                      ),
                      OutlinedButton(
                        onPressed: () => onReview(i, 'Rejected', 'Demo reviewer rejected this submission. Please review the challenge rules.'),
                        child: const Text('Demo reject'),
                      ),
                    ]),
                    const Text('Demo review controls are for testing only; a real app needs a secure moderator account.', style: TextStyle(fontSize: 10, color: Colors.black45)),
                  ]
                ]),
              ),
            );
          }),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String status;
  const _StatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = status == 'Approved'
        ? const Color(0xFF18845B)
        : status == 'Rejected'
            ? const Color(0xFFB42318)
            : const Color(0xFF9A6700);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(color: color.withOpacity(.10), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}
