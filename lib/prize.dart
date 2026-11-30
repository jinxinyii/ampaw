import 'dart:math';

enum PrizeKind { cash, surprise }

/// Cash prizes are always one of these bills, never loose change (butal).
const List<int> cashDenominations = [20, 50, 100, 200, 500, 1000];

class Prize {
  const Prize({
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.emoji,
    this.amount = 0,
  });

  final PrizeKind kind;
  final String title;
  final String subtitle;
  final String emoji;
  final int amount;

  bool get isCash => kind == PrizeKind.cash;
}

const List<Prize> _surprisePool = [
  Prize(
    kind: PrizeKind.surprise,
    emoji: '🤗',
    title: 'Libreng Yakap!',
    subtitle: 'Humingi ng yakap kay Ninong, Ninang o kahit sino.',
  ),
  Prize(
    kind: PrizeKind.surprise,
    emoji: '🎤',
    title: 'Kantahan Time!',
    subtitle: 'Kumanta ng paboritong Christmas carol.',
  ),
  Prize(
    kind: PrizeKind.surprise,
    emoji: '🍗',
    title: 'Noche Buena Priority',
    subtitle: 'Ikaw ang unang kukuha sa handa!',
  ),
  Prize(
    kind: PrizeKind.surprise,
    emoji: '🙏',
    title: 'Mano Po!',
    subtitle: 'Magmano sa pinakamatanda sa pamilya para sa basbas.',
  ),
  Prize(
    kind: PrizeKind.surprise,
    emoji: '💃',
    title: 'Sayaw Pasko!',
    subtitle: 'Sumayaw ng 10 segundo. Walang hiya-hiya!',
  ),
  Prize(
    kind: PrizeKind.surprise,
    emoji: '🎁',
    title: 'Pamasko Coupon',
    subtitle: 'I-redeem sa host para sa munting regalo.',
  ),
  Prize(
    kind: PrizeKind.surprise,
    emoji: '😅',
    title: 'Sa Susunod Na Lang!',
    subtitle: 'Walang cash ngayon, pero mas malaki next year!',
  ),
  Prize(
    kind: PrizeKind.surprise,
    emoji: '🎄',
    title: 'Christmas Wish',
    subtitle: 'Sabihin nang malakas ang wish mo ngayong Pasko.',
  ),
];

/// How many ampaw can hold cash (about 70%).
int cashSlotsFor(int count) => (count * 0.7).round().clamp(1, count).toInt();

/// Largest budget that can be handed out in bills for [count] ampaw.
int maxBudgetFor(int count) => cashSlotsFor(count) * 1000;

/// Builds a shuffled list of [count] prizes.
///
/// Cash prizes are only ₱20, ₱50, ₱100, ₱200, ₱500 or ₱1000. Their total is
/// as close to [budget] as those bills allow (never above it, and less than
/// ₱20 short). The remaining ampaw hold surprises.
List<Prize> generatePrizes({
  required int budget,
  required int count,
  Random? random,
}) {
  final rng = random ?? Random();
  final slots = cashSlotsFor(count);

  // Work in units of ₱10. minItems[u] = fewest bills that make u units.
  final maxUnits = min(budget, slots * 1000) ~/ 10;
  const inf = 1 << 30;
  final minItems = List<int>.filled(maxUnits + 1, inf);
  minItems[0] = 0;
  for (var u = 1; u <= maxUnits; u++) {
    for (final d in cashDenominations) {
      final du = d ~/ 10;
      if (du <= u && minItems[u - du] + 1 < minItems[u]) {
        minItems[u] = minItems[u - du] + 1;
      }
    }
  }

  // Largest amount we can hand out exactly using at most [slots] bills.
  var target = maxUnits;
  while (target > 0 && minItems[target] > slots) {
    target--;
  }

  final amounts = <int>[];
  var remaining = target;
  var slotsLeft = slots;
  while (remaining > 0 && slotsLeft > 0) {
    // Only bills that still leave the rest payable with the slots left.
    final options = <int>[
      for (final d in cashDenominations)
        if (d ~/ 10 <= remaining &&
            minItems[remaining - d ~/ 10] <= slotsLeft - 1)
          d,
    ];
    // Small bills are more likely; big ones are the occasional jackpot.
    final weights = <double>[
      for (final d in options) 1 / pow(d / 20, 0.9).toDouble(),
    ];
    final total = weights.reduce((a, b) => a + b);
    var roll = rng.nextDouble() * total;
    var pick = options.last;
    for (var i = 0; i < options.length; i++) {
      roll -= weights[i];
      if (roll <= 0) {
        pick = options[i];
        break;
      }
    }
    amounts.add(pick);
    remaining -= pick ~/ 10;
    slotsLeft--;
  }

  final prizes = <Prize>[
    for (final a in amounts)
      Prize(
        kind: PrizeKind.cash,
        emoji: a >= 500 ? '🤑' : '💰',
        title: '₱$a',
        subtitle: a >= 500
            ? 'Jackpot! Maligayang Pasko!'
            : 'Pamasko mo ito. Maligayang Pasko!',
        amount: a,
      ),
  ];

  final surpriseCount = count - amounts.length;
  if (surpriseCount > 0) {
    final pool = List<Prize>.of(_surprisePool)..shuffle(rng);
    for (var i = 0; i < surpriseCount; i++) {
      prizes.add(pool[i % pool.length]);
    }
  }

  prizes.shuffle(rng);
  return prizes;
}
