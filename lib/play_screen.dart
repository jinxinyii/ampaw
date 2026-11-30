import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'ampaw_tile.dart';
import 'prize.dart';

class PlayScreen extends StatefulWidget {
  const PlayScreen({super.key, required this.budget, required this.count});

  final int budget;
  final int count;

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  late List<Prize> _prizes;
  late List<bool> _opened;
  int _won = 0;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  void _reset() {
    _prizes = generatePrizes(budget: widget.budget, count: widget.count);
    _opened = List<bool>.filled(widget.count, false);
    _won = 0;
  }

  int get _remaining => _opened.where((o) => !o).length;

  Future<void> _pick(int i) async {
    HapticFeedback.mediumImpact();
    final prize = _prizes[i];
    setState(() {
      _opened[i] = true;
      if (prize.isCash) _won += prize.amount;
    });
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Center(
          child: Text(prize.emoji, style: const TextStyle(fontSize: 64)),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              prize.title,
              textAlign: TextAlign.center,
              style: Theme.of(ctx).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: prize.isCash
                        ? const Color(0xFF2E7D32)
                        : Theme.of(ctx).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: 8),
            Text(prize.subtitle, textAlign: TextAlign.center),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Salamat po!'),
          ),
        ],
      ),
    );
    if (mounted && _remaining == 0) _showFinished();
  }

  void _showFinished() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tapos na! 🎉'),
        content: Text('Naibigay na ang lahat ng ₱$_won.\nMaligayang Pasko!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              setState(_reset);
            },
            child: const Text('Maglaro ulit'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Bumalik'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmReshuffle() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ibalasa ang mga ampaw?'),
        content: const Text('Magsisimula ulit ang laro.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Hindi'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Oo'),
          ),
        ],
      ),
    );
    if (ok == true) setState(_reset);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pumili ng Ampaw'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Ibalasa',
            icon: const Icon(Icons.shuffle),
            onPressed: _confirmReshuffle,
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFFC8E6C9),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Natira: $_remaining ampaw',
                    style: theme.textTheme.titleMedium),
                Text(
                  'Napanalunan: ₱$_won',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1B5E20),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
              ),
              itemCount: widget.count,
              itemBuilder: (_, i) => AmpawTile(
                index: i,
                opened: _opened[i],
                prize: _opened[i] ? _prizes[i] : null,
                onTap: () => _pick(i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
