class Trivia {
  int _triviaStage = 0;

  final List<Map<String, dynamic>> _triviaBase = [
    {
      'question': 'What does CPU stand for?',
      'options': [
        'Central Processing Unit',
        'Computer Personal Unit',
        'Central Performance Utility',
        'Core Processing User'
      ],
      'answerIndex': 0,
    },
    {
      'question': 'Which company developed the Android operating system?',
      'options': ['Apple', 'Google', 'Microsoft', 'IBM'],
      'answerIndex': 1,
    },
    {
      'question': 'Which language is primarily used for web development?',
      'options': ['Python', 'C++', 'HTML', 'Java'],
      'answerIndex': 2,
    },
    {
      'question': 'What year was the first iPhone released?',
      'options': ['2005', '2006', '2007', '2008'],
      'answerIndex': 2,
    },
    {
      'question': 'What does “AI” stand for in technology?',
      'options': [
        'Automated Internet',
        'Artificial Intelligence',
        'Advanced Interface',
        'Algorithmic Input'
      ],
      'answerIndex': 1,
    },
    {
      'question': 'Which of these is an example of an open-source operating system?',
      'options': ['Windows', 'macOS', 'Linux', 'ChromeOS'],
      'answerIndex': 2,
    },
    {
      'question': 'Which company owns GitHub?',
      'options': ['Apple', 'Microsoft', 'Amazon', 'Google'],
      'answerIndex': 1,
    },
    {
      'question': 'What is the main function of RAM?',
      'options': [
        'Store permanent data',
        'Process images',
        'Temporary data storage',
        'Handle network requests'
      ],
      'answerIndex': 2,
    },
    {
      'question': 'What is the full form of USB?',
      'options': [
        'Universal Serial Bus',
        'Unified System Base',
        'Universal Software Bridge',
        'User Service Bus'
      ],
      'answerIndex': 0,
    },
    {
      'question': 'What does HTTP stand for?',
      'options': [
        'HyperText Transfer Protocol',
        'High Transfer Text Program',
        'HyperText Translation Process',
        'Host Transfer Tool Protocol'
      ],
      'answerIndex': 0,
    },
  ];

  final List<int?> _userAnswers = List.filled(10, null);

  // === Question & Answer Retrieval ===
  String findTrivia() => _triviaBase[_triviaStage]['question'];
  List<String> findOptions() =>
      List<String>.from(_triviaBase[_triviaStage]['options']);
  bool isCorrect(int selectedIndex) =>
      selectedIndex == _triviaBase[_triviaStage]['answerIndex'];

  // === Navigation ===
  void otherTrivia() {
    if (_triviaStage < _triviaBase.length - 1) _triviaStage++;
  }

  void previousTrivia() {
    if (_triviaStage > 0) _triviaStage--;
  }

  bool theEnd() => _triviaStage >= _triviaBase.length - 1;

  void startOver() {
    _triviaStage = 0;
    for (int i = 0; i < _userAnswers.length; i++) {
      _userAnswers[i] = null;
    }
  }

  // === Tracking User Answers ===
  void recordAnswer(int index) => _userAnswers[_triviaStage] = index;
  List<int?> get userAnswers => _userAnswers;

  // === Exposed Metadata for Review Screen ===
  String getQuestionText(int index) => _triviaBase[index]['question'];
  List<String> getOptions(int index) =>
      List<String>.from(_triviaBase[index]['options']);
  int getCorrectAnswerIndex(int index) => _triviaBase[index]['answerIndex'];

  int get currentIndex => _triviaStage;
  int get totalQuestions => _triviaBase.length;
}
