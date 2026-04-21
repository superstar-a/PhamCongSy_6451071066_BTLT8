class WordEntry {
  final int? id;
  final String word;
  final String meaning;

  WordEntry({this.id, required this.word, required this.meaning});

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'word': word,
        'meaning': meaning,
      };

  factory WordEntry.fromMap(Map<String, dynamic> m) => WordEntry(
        id: m['id'] as int?,
        word: m['word'] as String? ?? '',
        meaning: m['meaning'] as String? ?? '',
      );

  factory WordEntry.fromJson(Map<String, dynamic> m) => WordEntry(
        word: m['word'] as String? ?? '',
        meaning: m['meaning'] as String? ?? '',
      );
}
