import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'play_screen.dart';
import 'prize.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final _budgetCtrl = TextEditingController(text: '500');
  int _count = 12;
  String? _error;

  @override
  void dispose() {
    _budgetCtrl.dispose();
    super.dispose();
  }

  void _start() {
    final budget = int.tryParse(_budgetCtrl.text.trim()) ?? 0;
    if (budget < 50) {
      setState(() => _error = 'Maglagay ng hindi bababa sa ₱50.');
      return;
    }
    final maxBudget = maxBudgetFor(_count);
    if (budget > maxBudget) {
      setState(() => _error = 'Hanggang ₱$maxBudget lang para sa $_count ampaw.');
      return;
    }
    setState(() => _error = null);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PlayScreen(budget: budget, count: _count),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🎄', style: TextStyle(fontSize: 64)),
                  Text(
                    'Ampaw',
                    style: theme.textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Text(
                    'Pumili ng ampaw, tuklasin ang pamasko!',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    controller: _budgetCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: 'Kabuuang pamasko (cash)',
                      prefixText: '₱ ',
                      errorText: _error,
                      border: const OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Bilang ng ampaw: $_count',
                      style: theme.textTheme.titleMedium),
                  Slider(
                    value: _count.toDouble(),
                    min: 2,
                    max: 50,
                    divisions: 48,
                    label: '$_count',
                    onChanged: (v) => setState(() => _count = v.round()),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _start,
                      icon: const Icon(Icons.card_giftcard),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text('Simulan!', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Walang butal! Ang cash ay ₱20, ₱50, ₱100, ₱200, ₱500 '
                    'o ₱1000 lang. Kung hindi eksakto ang budget, '
                    'ibababa ito sa pinakamalapit na kaya.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
