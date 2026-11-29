import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_sozcuk_gezgini/oyun_sozcuk_gezgini.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(sozcukGezginiConfig.title.length, 33);
    expect(sozcukGezginiConfig.tagline.length, 33);
    for (final s in sozcukGezginiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(sozcukGezginiConfig.gameId, sozcukGezginiId);
    expect(sozcukGezginiRules.gameId, sozcukGezginiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(sozcukGezginiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: sozcukGezginiId, optionalMechanics: sozcukGezginiRules.optionalMechanics);
    for (final l in ['tr', 'en', 'ja']) {
      sozcukGezginiRules.lang = l;
      for (final lv in [1, 2, 3, 5, 10, 77, 1500, 33333, 99999]) {
      expect(sozcukGezginiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
    }
  });
}
