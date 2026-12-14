import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/prefs.dart';
import '../data/local_guest_store.dart';
import '../data/models.dart';
import '../data/user_repository.dart';
import '../settings/app_settings.dart';
import 'engine/ast.dart';
import 'engine/difficulty.dart';
import 'engine/number_difficulty.dart';
import 'engine/parser.dart';
import 'engine/tokens.dart';
import 'engine/unsolvable_plates.dart';

const maxLives = 3;

/// One-shot events the UI reacts to (sounds, animations, snackbars).
sealed class GameEvent {
  GameEvent() : serial = _serial++;
  static int _serial = 0;
  final int serial;
}

class HitEvent extends GameEvent {
  HitEvent(this.points, this.latex);
  final int points;
  final String latex;
}

class MissEvent extends GameEvent {
  MissEvent(this.error);
  final MathError error;
}

class BittenEvent extends GameEvent {
  BittenEvent(this.plate, this.level);
  final String plate;
  final Difficulty level;
}

class SkipEvent extends GameEvent {}

class InvalidKeyEvent extends GameEvent {}

class SaveFailedEvent extends GameEvent {
  SaveFailedEvent(this.message);
  final String message;
}

@immutable
class GameState {
  const GameState({
    required this.level,
    required this.plate,
    required this.tokens,
    required this.cursor,
    required this.plateSerial,
    this.score = 0,
    this.lives = maxLives,
    this.streak = 0,
    this.solvedThisRun = 0,
    this.usedHint = false,
    this.error,
    this.gameOver = false,
    this.allSolved = false,
    this.filterEmpty = false,
    this.event,
    this.initialProgress = 0,
    this.numberDifficulty,
  });

  final Difficulty level;

  /// Optional filter of the number difficulty (complexity of the plate).
  final NumberDifficulty? numberDifficulty;

  /// The four digits, e.g. "0427".
  final String plate;
  final List<Token> tokens;

  /// Insertion point: 0 = before the first token.
  final int cursor;

  /// Changes every time a new zombie appears.
  final int plateSerial;
  final int score;
  final int lives;
  final int streak;
  final int solvedThisRun;
  final bool usedHint;

  /// Last error, highlighted on the plate until the player edits it.
  final MathError? error;
  final bool gameOver;
  final bool allSolved;

  /// No solvable plate of the level matches the chosen number difficulty.
  final bool filterEmpty;
  final GameEvent? event;

  /// Zombie progress restored from a saved game (0..1).
  final double initialProgress;

  String get latex => plateToLatex(tokens);

  String get display => tokensToDisplay(tokens);

  GameState copyWith({
    String? plate,
    List<Token>? tokens,
    int? cursor,
    int? plateSerial,
    int? score,
    int? lives,
    int? streak,
    int? solvedThisRun,
    bool? usedHint,
    MathError? error,
    bool clearError = false,
    bool? gameOver,
    bool? allSolved,
    bool? filterEmpty,
    GameEvent? event,
    double? initialProgress,
    NumberDifficulty? numberDifficulty,
  }) => GameState(
    level: level,
    plate: plate ?? this.plate,
    tokens: tokens ?? this.tokens,
    cursor: cursor ?? this.cursor,
    plateSerial: plateSerial ?? this.plateSerial,
    score: score ?? this.score,
    lives: lives ?? this.lives,
    streak: streak ?? this.streak,
    solvedThisRun: solvedThisRun ?? this.solvedThisRun,
    usedHint: usedHint ?? this.usedHint,
    error: clearError ? null : (error ?? this.error),
    gameOver: gameOver ?? this.gameOver,
    allSolved: allSolved ?? this.allSolved,
    filterEmpty: filterEmpty ?? this.filterEmpty,
    event: event ?? this.event,
    initialProgress: initialProgress ?? this.initialProgress,
    numberDifficulty: numberDifficulty ?? this.numberDifficulty,
  );
}

/// Game logic for one level. Created by [GameController.start] once the set
/// of solved plates has been loaded from Firestore.
class GameController extends Notifier<GameState?> {
  final _random = math.Random();
  int _nextId = 1000;
  Set<String> _solved = {};
  final Set<String> _skipped = {};
  double _progress = 0;
  String? _uid;

  @override
  GameState? build() => null;

  // ---------------------------------------------------------------- setup

  /// Starts (or resumes, if a game was saved) a game at [level], optionally
  /// filtering plates by the chosen [numberDifficulty].
  void start(
    Difficulty level,
    Set<String> solved,
    String? uid, {
    NumberDifficulty? numberDifficulty,
  }) {
    _solved = {...solved};
    _uid = uid;
    final restored = _restore(level, numberDifficulty);
    if (restored != null &&
        !_solved.contains(restored.plate) &&
        !unsolvablePlates(level).contains(restored.plate)) {
      state = restored;
      _progress = restored.initialProgress;
      return;
    }
    state = _fresh(level, numberDifficulty: numberDifficulty);
  }

  GameState _fresh(
    Difficulty level, {
    int serial = 0,
    NumberDifficulty? numberDifficulty,
  }) {
    final plate = _pickPlate(level, numberDifficulty: numberDifficulty);
    final filterEmpty =
        plate == null &&
        numberDifficulty != null &&
        !_hasPool(level, numberDifficulty);
    return GameState(
      level: level,
      plate: plate ?? '0000',
      tokens: plate == null ? const [] : _initialTokens(plate),
      cursor: 0,
      plateSerial: serial,
      allSolved: plate == null && !filterEmpty,
      filterEmpty: filterEmpty,
      numberDifficulty: numberDifficulty,
    );
  }

  bool _matchesDifficulty(String plate, NumberDifficulty? numberDifficulty) =>
      numberDifficulty == null ||
      numberDifficultyOfPlate(plate) == numberDifficulty;

  bool _hasPool(Difficulty level, NumberDifficulty? numberDifficulty) {
    final impossible = unsolvablePlates(level);
    for (var i = 0; i < 10000; i++) {
      final code = _code(i);
      if (impossible.contains(code)) continue;
      if (_matchesDifficulty(code, numberDifficulty)) return true;
    }
    return false;
  }

  /// A random plate the player has not solved yet and that has a solution
  /// at [level] (impossible plates are never dealt). Null when every
  /// solvable plate of the level (and number difficulty) is solved.
  String? _pickPlate(
    Difficulty level, {
    String? exclude,
    NumberDifficulty? numberDifficulty,
  }) {
    final impossible = unsolvablePlates(level);
    final candidates = [
      for (var i = 0; i < 10000; i++)
        if (!impossible.contains(_code(i)) &&
            !_solved.contains(_code(i)) &&
            _matchesDifficulty(_code(i), numberDifficulty))
          _code(i),
    ];
    if (candidates.isEmpty) return null;
    var open = [
      for (final p in candidates)
        if (p != exclude && !_skipped.contains(p)) p,
    ];
    if (open.isEmpty) {
      // Every unsolved plate was skipped: let skipped ones come back.
      _skipped.clear();
      open = [
        for (final p in candidates)
          if (p != exclude) p,
      ];
    }
    if (open.isEmpty) return exclude; // only the current plate is left
    return open[_random.nextInt(open.length)];
  }

  static String _code(int i) => i.toString().padLeft(4, '0');

  /// The four digits with the "=" already loaded in the middle: the equals
  /// sign is always needed, so the player starts with it in place (and can
  /// move it anywhere).
  List<Token> _initialTokens(String plate) {
    final digits = [
      for (final c in plate.split('')) DigitToken(_id(), int.parse(c)),
    ];
    return [
      digits[0],
      digits[1],
      OpToken(_id(), Op.equals),
      digits[2],
      digits[3],
    ];
  }

  int _id() => _nextId++;

  // ------------------------------------------------------------- editing

  GameState get _s => state!;

  void _edit(List<Token> tokens, int cursor) {
    state = _s.copyWith(tokens: tokens, cursor: cursor, clearError: true);
    _save();
  }

  void setCursor(int cursor) {
    if (state == null) return;
    state = _s.copyWith(cursor: cursor.clamp(0, _s.tokens.length));
  }

  void moveCursor(int delta) => setCursor(_s.cursor + delta);

  /// Inserts the operator of [button] at the cursor.
  void press(OpButton button) {
    if (state == null || _s.gameOver) return;
    if (!_s.level.buttons.contains(button)) {
      state = _s.copyWith(event: InvalidKeyEvent());
      return;
    }
    final op = button.ops.length == 1
        ? button.ops.first
        : _smartBracket(button);
    insert(op);
  }

  /// Inserts [button] at [gapIndex], moving the cursor there first.
  void insertButtonAt(OpButton button, int gapIndex) {
    if (state == null || _s.gameOver) return;
    if (!_s.level.buttons.contains(button)) {
      state = _s.copyWith(event: InvalidKeyEvent());
      return;
    }
    setCursor(gapIndex);
    press(button);
  }

  /// Moves an existing [token] on the plate to [targetGap].
  void moveToken(OpToken token, int targetGap) {
    if (state == null || _s.gameOver) return;
    final currentIndex = _s.tokens.indexWhere((t) => t.id == token.id);
    if (currentIndex < 0) return;
    final clampedGap = targetGap.clamp(0, _s.tokens.length);
    if (clampedGap == currentIndex || clampedGap == currentIndex + 1) return;
    final tokens = [..._s.tokens];
    final moved = tokens.removeAt(currentIndex);
    final insertIndex = currentIndex < clampedGap ? clampedGap - 1 : clampedGap;
    tokens.insert(insertIndex, moved);
    _edit(tokens, insertIndex + 1);
  }

  /// Opening or closing bracket for the single-button pairs (|x|, ⌊x⌋, ⌈x⌉).
  Op _smartBracket(OpButton button) {
    final open = button.ops.first;
    final close = button.ops.last;
    final before = _s.tokens.take(_s.cursor).toList();
    var depth = 0;
    for (final t in before) {
      if (t is OpToken && t.op == open) depth++;
      if (t is OpToken && t.op == close) depth--;
    }
    final prev = before.isEmpty ? null : before.last;
    return depth > 0 && endsOperand(prev) ? close : open;
  }

  void insert(Op op) {
    if (state == null || _s.gameOver) return;
    if (!_s.level.allows(op)) {
      state = _s.copyWith(event: InvalidKeyEvent());
      return;
    }
    final tokens = [..._s.tokens];
    var cursor = _s.cursor;
    if (op == Op.equals) {
      // Only one "=": loading it again moves it.
      final existing = tokens.indexWhere(
        (t) => t is OpToken && t.op == Op.equals,
      );
      if (existing >= 0) {
        tokens.removeAt(existing);
        if (existing < cursor) cursor--;
      }
    }
    tokens.insert(cursor, OpToken(_id(), op));
    _edit(tokens, cursor + 1);
  }

  /// Keyboard input ("typing of the dead"). Returns false if ignored.
  bool type(String ch) {
    if (state == null || _s.gameOver) return false;
    final digit = int.tryParse(ch);
    if (digit != null) return _typeDigit(digit);
    final Op? op = switch (ch) {
      '+' => Op.plus,
      '-' => Op.minus,
      '/' => Op.divide,
      '(' => Op.lparen,
      ')' => Op.rparen,
      '!' => Op.factorial,
      '=' => Op.equals,
      '^' => Op.power,
      's' || 'S' || 'r' || 'R' => Op.sqrt,
      'c' || 'C' => Op.cbrt,
      '[' => Op.floorOpen,
      ']' => Op.floorClose,
      '{' => Op.ceilOpen,
      '}' => Op.ceilClose,
      _ => null,
    };
    if (ch == '*' || ch == 'x' || ch == 'X') {
      final prev = _s.cursor > 0 ? _s.tokens[_s.cursor - 1] : null;
      if (ch == '*' && prev is OpToken && prev.op == Op.times) {
        // "**" typed: upgrade the multiplication to a power.
        if (!_s.level.allows(Op.power)) {
          state = _s.copyWith(event: InvalidKeyEvent());
          return true;
        }
        final tokens = [..._s.tokens];
        tokens[_s.cursor - 1] = OpToken(_id(), Op.power);
        _edit(tokens, _s.cursor);
        return true;
      }
      insert(Op.times);
      return true;
    }
    if (ch == '|') {
      press(OpButton.abs);
      return true;
    }
    if (op == null) return false;
    insert(op);
    return true;
  }

  /// Typing the next digit of the plate just moves the cursor past it.
  bool _typeDigit(int digit) {
    for (var i = _s.cursor; i < _s.tokens.length; i++) {
      final t = _s.tokens[i];
      if (t is DigitToken) {
        if (t.value == digit) {
          setCursor(i + 1);
          return true;
        }
        break;
      }
    }
    state = _s.copyWith(event: InvalidKeyEvent());
    return true;
  }

  void backspace() {
    if (state == null || _s.cursor == 0) return;
    final prev = _s.tokens[_s.cursor - 1];
    if (prev is DigitToken) {
      moveCursor(-1);
      return;
    }
    final tokens = [..._s.tokens]..removeAt(_s.cursor - 1);
    _edit(tokens, _s.cursor - 1);
  }

  void deleteForward() {
    if (state == null || _s.cursor >= _s.tokens.length) return;
    final next = _s.tokens[_s.cursor];
    if (next is DigitToken) {
      moveCursor(1);
      return;
    }
    final tokens = [..._s.tokens]..removeAt(_s.cursor);
    _edit(tokens, _s.cursor);
  }

  /// Removes the operator with [id] (tapped on the plate).
  void removeToken(int id) {
    if (state == null) return;
    final index = _s.tokens.indexWhere((t) => t.id == id);
    if (index < 0 || _s.tokens[index] is DigitToken) return;
    final tokens = [..._s.tokens]..removeAt(index);
    final cursor = _s.cursor > index ? _s.cursor - 1 : _s.cursor;
    _edit(tokens, cursor);
  }

  /// Sends every operator back to the belt (digits stay).
  void clear() {
    if (state == null) return;
    // Back to the starting layout: the "=" stays, in the middle.
    final digits = _s.tokens.whereType<DigitToken>().toList();
    final equals = _s.tokens.whereType<OpToken>().firstWhere(
      (t) => t.op == Op.equals,
      orElse: () => OpToken(_id(), Op.equals),
    );
    _edit([digits[0], digits[1], equals, digits[2], digits[3]], 0);
  }

  // ------------------------------------------------------------- actions

  /// Checks the plate. On success the zombie is shot and a new one appears.
  CheckResult fire() {
    final s = _s;
    final result = checkPlate(s.tokens, s.level);
    if (!result.isCorrect) {
      state = s.copyWith(
        error: result.error,
        streak: 0,
        event: MissEvent(result.error!),
      );
      _save();
      return result;
    }
    final points = _points(s);
    final record = SolveRecord(
      level: s.level,
      plate: s.plate,
      expression: s.display,
      latex: result.equation!.toLatex(),
      points: points,
      usedHint: s.usedHint,
    );
    _solved.add(s.plate);
    final streak = s.streak + 1;
    _persistSolve(record, streak);
    final next = _pickPlate(
      s.level,
      exclude: s.plate,
      numberDifficulty: s.numberDifficulty,
    );
    state = s.copyWith(
      plate: next ?? s.plate,
      tokens: next == null ? const [] : _initialTokens(next),
      cursor: 0,
      plateSerial: s.plateSerial + 1,
      score: s.score + points,
      streak: streak,
      solvedThisRun: s.solvedThisRun + 1,
      usedHint: false,
      clearError: true,
      allSolved: next == null,
      event: HitEvent(points, record.latex),
      initialProgress: 0,
    );
    _progress = 0;
    _save();
    return result;
  }

  int _points(GameState s) {
    final speed = ref.read(settingsProvider).zombieSpeed;
    final timeBonus = speed == ZombieSpeed.off ? 0.0 : 0.5 * (1 - _progress);
    final streakBonus = 1 + 0.1 * math.min(s.streak, 10);
    final hintFactor = s.usedHint ? 0.25 : 1.0;
    return math.max(
      1,
      (s.level.basePoints * (1 + timeBonus) * streakBonus * hintFactor).round(),
    );
  }

  Future<void> _persistSolve(SolveRecord record, int streak) async {
    final uid = _uid;
    try {
      if (uid == null) {
        await ref
            .read(localGuestStoreProvider)
            .recordSolve(record, streak: streak);
      } else {
        await ref
            .read(userRepositoryProvider)
            .recordSolve(uid, record, streak: streak);
      }
      if (!ref.mounted) return;
      ref.read(dataVersionProvider.notifier).bump();
    } catch (e) {
      if (!ref.mounted) return;
      if (state != null) {
        state = _s.copyWith(event: SaveFailedEvent('$e'));
      }
    }
  }

  void useHint() {
    if (state == null) return;
    state = _s.copyWith(usedHint: true);
    _save();
  }

  /// The player gives up on this plate: the same zombie keeps walking with a
  /// new plate, so skipping costs the time already spent (spamming "Skip" is
  /// not a free escape). The streak is lost.
  void skip() {
    if (state == null || _s.gameOver) return;
    _skipped.add(_s.plate);
    _nextPlate(event: SkipEvent(), streak: 0, progress: _progress);
  }

  /// The zombie reached the player.
  void zombieArrived() {
    if (state == null || _s.gameOver) return;
    final s = _s;
    final lives = s.lives - 1;
    final event = BittenEvent(s.plate, s.level);
    if (lives <= 0) {
      state = s.copyWith(lives: 0, gameOver: true, streak: 0, event: event);
      _clearSave();
      final uid = _uid;
      final runFuture = uid == null
          ? ref.read(localGuestStoreProvider).recordRun(s.score)
          : ref.read(userRepositoryProvider).recordRun(uid, s.score);
      runFuture
          .then((_) {
            if (ref.mounted) {
              ref.read(dataVersionProvider.notifier).bump();
            }
          })
          .catchError((Object e) {
            if (ref.mounted && state != null) {
              state = _s.copyWith(event: SaveFailedEvent('$e'));
            }
          });
      return;
    }
    _skipped.add(s.plate);
    state = s.copyWith(lives: lives);
    _nextPlate(event: event, streak: 0);
  }

  void _nextPlate({
    required GameEvent event,
    required int streak,
    double progress = 0,
  }) {
    final s = _s;
    final next = _pickPlate(
      s.level,
      exclude: s.plate,
      numberDifficulty: s.numberDifficulty,
    );
    state = s.copyWith(
      plate: next ?? s.plate,
      tokens: next == null ? const [] : _initialTokens(next),
      cursor: 0,
      plateSerial: s.plateSerial + 1,
      streak: streak,
      usedHint: false,
      clearError: true,
      allSolved: next == null,
      event: event,
      initialProgress: progress,
    );
    _progress = progress;
    _save();
  }

  void restart() {
    if (state == null) return;
    state = _fresh(
      _s.level,
      serial: _s.plateSerial + 1,
      numberDifficulty: _s.numberDifficulty,
    );
    _progress = 0;
    _save();
  }

  /// Called by the zombie animation so the game can be resumed later.
  void reportProgress(double progress) {
    _progress = progress;
    _save();
  }

  // --------------------------------------------------------- persistence

  void _save() {
    final s = state;
    if (s == null || s.gameOver) return;
    final prefs = ref.read(sharedPreferencesProvider);
    prefs.setString(
      PrefKeys.game(_uid ?? '', s.level.name),
      jsonEncode({
        'plate': s.plate,
        'tokens': [
          for (final t in s.tokens)
            switch (t) {
              DigitToken(:final value) => '$value',
              OpToken(:final op) => op.name,
            },
        ],
        'cursor': s.cursor,
        'score': s.score,
        'lives': s.lives,
        'streak': s.streak,
        'solvedThisRun': s.solvedThisRun,
        'usedHint': s.usedHint,
        'progress': _progress,
        'serial': s.plateSerial,
        if (s.numberDifficulty != null)
          'numberDifficulty': s.numberDifficulty!.name,
      }),
    );
  }

  void _clearSave() {
    final s = state;
    if (s == null) return;
    ref
        .read(sharedPreferencesProvider)
        .remove(PrefKeys.game(_uid ?? '', s.level.name));
  }

  GameState? _restore(Difficulty level, NumberDifficulty? numberDifficulty) {
    final raw = ref
        .read(sharedPreferencesProvider)
        .getString(PrefKeys.game(_uid ?? '', level.name));
    if (raw == null) return null;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final savedDifficulty = numberDifficultyFromName(
        m['numberDifficulty'] as String?,
      );
      if (savedDifficulty != numberDifficulty) return null;
      final plate = m['plate'] as String;
      final tokens = <Token>[
        for (final raw in (m['tokens'] as List).cast<String>())
          int.tryParse(raw) != null
              ? DigitToken(_id(), int.parse(raw))
              : OpToken(_id(), Op.values.byName(raw)),
      ];
      final digits = tokens.whereType<DigitToken>().map((d) => d.value).join();
      if (digits != plate) return null;
      return GameState(
        level: level,
        plate: plate,
        tokens: tokens,
        cursor: (m['cursor'] as int).clamp(0, tokens.length),
        plateSerial: m['serial'] as int? ?? 0,
        score: m['score'] as int? ?? 0,
        lives: (m['lives'] as int? ?? maxLives).clamp(1, maxLives),
        streak: m['streak'] as int? ?? 0,
        solvedThisRun: m['solvedThisRun'] as int? ?? 0,
        usedHint: m['usedHint'] as bool? ?? false,
        initialProgress: (m['progress'] as num? ?? 0).toDouble().clamp(0, 0.95),
        numberDifficulty: numberDifficulty,
      );
    } catch (_) {
      return null;
    }
  }
}

final gameControllerProvider =
    NotifierProvider.autoDispose<GameController, GameState?>(
      GameController.new,
    );
