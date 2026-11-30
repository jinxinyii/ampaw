import 'dart:math';

import 'package:ampaw/prize.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('cash prizes are only whole bills and add up close to the budget', () {
    for (final budget in [50, 100, 503, 1000, 2500]) {
      for (final count in [2, 6, 12, 24, 50]) {
        if (budget > maxBudgetFor(count)) continue;
        for (var seed = 0; seed < 20; seed++) {
          final prizes = generatePrizes(
            budget: budget,
            count: count,
            random: Random(seed),
          );
          final cash = prizes.where((p) => p.isCash).toList();
          final total = cash.fold<int>(0, (a, p) => a + p.amount);
          final reason = 'budget=$budget count=$count seed=$seed';

          expect(prizes.length, count, reason: reason);
          expect(cash.every((p) => cashDenominations.contains(p.amount)), isTrue,
              reason: reason);
          expect(total <= budget, isTrue, reason: reason);
          expect(budget - total < 20, isTrue, reason: reason);
        }
      }
    }
  });

  test('maxBudgetFor can always be handed out', () {
    for (final count in [2, 6, 12, 24, 50]) {
      final budget = maxBudgetFor(count);
      final prizes = generatePrizes(budget: budget, count: count);
      final total =
          prizes.where((p) => p.isCash).fold<int>(0, (a, p) => a + p.amount);
      expect(total, budget);
    }
  });
}
