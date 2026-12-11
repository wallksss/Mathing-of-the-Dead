import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/prefs.dart';
import '../game/engine/difficulty.dart';
import 'models.dart';

/// Local persistence for guest players (stored in SharedPreferences).
class LocalGuestStore {
  LocalGuestStore(this._prefs);

  final SharedPreferences _prefs;

  static const guestUid = 'guest';

  Map<String, dynamic> _readProfileMap() {
    final raw = _prefs.getString(PrefKeys.guestProfile);
    if (raw == null || raw.isEmpty) return <String, dynamic>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {
      // Ignore corrupted local profile data and fall back to defaults.
    }
    return <String, dynamic>{};
  }

  Future<void> _writeProfileMap(Map<String, dynamic> map) =>
      _prefs.setString(PrefKeys.guestProfile, jsonEncode(map));

  Future<PlayerProfile> loadProfile() async {
    final d = _readProfileMap();
    if (d['solved'] == null) {
      final records = await history();
      if (records.isNotEmpty) {
        var score = 0;
        final byLevel = <String, int>{};
        for (final r in records) {
          score += r.points;
          byLevel[r.level.name] = (byLevel[r.level.name] ?? 0) + 1;
        }
        return PlayerProfile(
          uid: guestUid,
          nickname: (d['nickname'] as String?) ?? '',
          score: score,
          solved: records.length,
          bestStreak: (d['bestStreak'] as num?)?.toInt() ?? 0,
          bestRun: (d['bestRun'] as num?)?.toInt() ?? 0,
          solvedByLevel: byLevel,
        );
      }
    }
    return PlayerProfile.fromDoc(guestUid, d);
  }

  Future<Set<String>> solvedPlates(Difficulty level) async {
    final raw = _prefs.getString(PrefKeys.guestSolved(level.name));
    if (raw == null || raw.isEmpty) return <String>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return {for (final item in decoded) '$item'};
      }
    } catch (_) {
      // Ignore corrupted local solved set.
    }
    return <String>{};
  }

  Future<void> recordSolve(
    SolveRecord record, {
    required int streak,
  }) async {
    final solved = await solvedPlates(record.level);
    final isNew = solved.add(record.plate);
    await _prefs.setString(
      PrefKeys.guestSolved(record.level.name),
      jsonEncode(solved.toList()),
    );

    final records = _readRawRecords();
    records.removeWhere(
      (r) => r['level'] == record.level.name && r['plate'] == record.plate,
    );
    records.insert(0, {
      'level': record.level.name,
      'plate': record.plate,
      'expression': record.expression,
      'latex': record.latex,
      'points': record.points,
      'usedHint': record.usedHint,
      'solvedAt': DateTime.now().toIso8601String(),
    });
    if (records.length > 300) {
      records.removeRange(300, records.length);
    }
    await _prefs.setString(PrefKeys.guestRecords, jsonEncode(records));

    final profile = _readProfileMap();
    if (isNew) {
      final byLevel = Map<String, dynamic>.from(
        (profile['solvedByLevel'] as Map?) ?? const <String, dynamic>{},
      );
      byLevel[record.level.name] =
          ((byLevel[record.level.name] as num?)?.toInt() ?? 0) + 1;
      profile['score'] =
          ((profile['score'] as num?)?.toInt() ?? 0) + record.points;
      profile['solved'] = ((profile['solved'] as num?)?.toInt() ?? 0) + 1;
      profile['solvedByLevel'] = byLevel;
    }
    final bestStreak = (profile['bestStreak'] as num?)?.toInt() ?? 0;
    if (streak > bestStreak) {
      profile['bestStreak'] = streak;
    }
    await _writeProfileMap(profile);
  }

  Future<void> recordRun(int runScore) async {
    final profile = _readProfileMap();
    final bestRun = (profile['bestRun'] as num?)?.toInt() ?? 0;
    if (runScore > bestRun) {
      profile['bestRun'] = math.max(bestRun, runScore);
      await _writeProfileMap(profile);
    }
  }

  List<Map<String, dynamic>> _readRawRecords() {
    final raw = _prefs.getString(PrefKeys.guestRecords);
    if (raw == null || raw.isEmpty) return <Map<String, dynamic>>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return [
          for (final item in decoded)
            if (item is Map) Map<String, dynamic>.from(item),
        ];
      }
    } catch (_) {
      // Ignore corrupted local history data.
    }
    return <Map<String, dynamic>>[];
  }

  Future<List<SolveRecord>> history({int limit = 300}) async {
    final raw = _readRawRecords();
    final items = <SolveRecord>[
      for (final m in raw.take(limit))
        SolveRecord(
          level: Difficulty.fromName(m['level'] as String?),
          plate: m['plate'] as String? ?? '????',
          expression: m['expression'] as String? ?? '',
          latex: m['latex'] as String? ?? '',
          points: (m['points'] as num?)?.toInt() ?? 0,
          usedHint: m['usedHint'] as bool? ?? false,
          solvedAt: DateTime.tryParse(m['solvedAt'] as String? ?? ''),
        ),
    ];
    return items;
  }

  Future<void> updateNickname(String nickname) async {
    final profile = _readProfileMap();
    profile['nickname'] = nickname.trim();
    await _writeProfileMap(profile);
  }
}

final localGuestStoreProvider = Provider<LocalGuestStore>(
  (ref) => LocalGuestStore(ref.watch(sharedPreferencesProvider)),
);
