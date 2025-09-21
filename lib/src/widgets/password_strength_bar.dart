import 'package:flutter/material.dart';
import '../../models/password_complexity.dart';

class PasswordStrengthBar extends StatelessWidget {
  final String password;
  final PasswordComplexitySetting? rules;
  const PasswordStrengthBar({super.key, required this.password, this.rules});

  @override
  Widget build(BuildContext context) {
    final status = _evaluate(password, rules);
    final pct = status.score / status.maxScore;
    final color = _colorForScore(pct);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // bar
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(6),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: pct.clamp(0.0, 1.0),
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        // criteria list
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _criteriaRow('Passwords must have at least ${rules?.requiredLength ?? 8} characters', status.lengthOk),
            _criteriaRow('Passwords must have at least one uppercase (A-Z)', status.upperOk),
            _criteriaRow('Passwords must have at least one lowercase (a-z)', status.lowerOk),
            _criteriaRow('Passwords must have at least one digit (0-9)', status.digitOk),
            _criteriaRow('Passwords must have at least one special character', status.nonAlphaOk),
          ],
        ),
      ],
    );
  }

  Widget _criteriaRow(String text, bool ok) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(children: [
        Icon(ok ? Icons.check : Icons.close, size: 18, color: ok ? Colors.green : Colors.red),
        const SizedBox(width: 8),
        Flexible(child: Text(text, style: TextStyle(color: ok ? Colors.green[800] : Colors.grey[600]))),
      ]),
    );
  }

  Color _colorForScore(double pct) {
    if (pct <= 0.33) return Colors.orange;
    if (pct <= 0.66) return Colors.yellow.shade700;
    return Colors.green;
  }

  _PasswordStatus _evaluate(String pw, PasswordComplexitySetting? r) {
    final minLen = r?.requiredLength ?? 8;
    final lengthOk = pw.length >= minLen;
    final upperOk = r == null ? RegExp(r'[A-Z]').hasMatch(pw) : (!r.requireUppercase || RegExp(r'[A-Z]').hasMatch(pw));
    final lowerOk = r == null ? RegExp(r'[a-z]').hasMatch(pw) : (!r.requireLowercase || RegExp(r'[a-z]').hasMatch(pw));
    final digitOk = r == null ? RegExp(r'\d').hasMatch(pw) : (!r.requireDigit || RegExp(r'\d').hasMatch(pw));
    final nonAlphaOk = r == null ? RegExp(r'[^a-zA-Z0-9]').hasMatch(pw) : (!r.requireNonAlphanumeric || RegExp(r'[^a-zA-Z0-9]').hasMatch(pw));

    final checks = [lengthOk, upperOk, lowerOk, digitOk, nonAlphaOk];
    final score = checks.where((c) => c).length;
    return _PasswordStatus(score: score, maxScore: checks.length, lengthOk: lengthOk, upperOk: upperOk, lowerOk: lowerOk, digitOk: digitOk, nonAlphaOk: nonAlphaOk);
  }
}

class _PasswordStatus {
  final int score;
  final int maxScore;
  final bool lengthOk;
  final bool upperOk;
  final bool lowerOk;
  final bool digitOk;
  final bool nonAlphaOk;
  _PasswordStatus({
    required this.score,
    required this.maxScore,
    required this.lengthOk,
    required this.upperOk,
    required this.lowerOk,
    required this.digitOk,
    required this.nonAlphaOk,
  });
}
