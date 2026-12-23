import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/customs/EvaluationAICard.dart';
import 'package:swimmer_app/customs/EvaluationNoteCard.dart';
import 'package:swimmer_app/customs/EvaluationSwimmerCard.dart';
import 'package:swimmer_app/customs/EvaluationTaps.dart';
import 'package:swimmer_app/customs/EvaluationTopBar.dart';
import 'package:swimmer_app/customs/EvaluationTrialCard.dart';
import 'package:swimmer_app/customs/EvaluationsubmitButton.dart';
import 'package:swimmer_app/customs/custom%20AppBar.dart';
import 'package:swimmer_app/helper/EvaluationData.dart';

class EvaluationView extends StatefulWidget {
  const EvaluationView({super.key});

  @override
  State<EvaluationView> createState() => _EvaluationViewState();
}

class _EvaluationViewState extends State<EvaluationView> {
  int _tab = 0;
  final _notes = TextEditingController(text: AssessmentData.note);

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            customAppBar(text: "Evaluation"),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                children: [
                  const TopBar(model: AssessmentData.topBar),
                  const SizedBox(height: 8),
                  AssessmentSwimmerCard(
                    model: AssessmentData.swimmer,
                    onChange: () => _message('Swimmer list coming soon'),
                  ),
                  const SizedBox(height: 12),
                  AssessmentTabs(
                    titles: AssessmentData.trials,
                    selected: _tab,
                    onSelect: (i) => setState(() => _tab = i),
                  ),
                  const SizedBox(height: 12),
                  const TrialCard(model: AssessmentData.trial),
                  const SizedBox(height: 16),
                  AiCard(
                    onSummary: () =>
                        _notes.text = AssessmentData.note, // TODO: API
                    onDrills: () =>
                        _message('Drill suggestions need the API'), // TODO: API
                  ),
                  const SizedBox(height: 16),
                  NotesCard(controller: _notes),
                  const SizedBox(height: 16),
                  SubmitButton(
                    onPressed: () => _message('Evaluation submitted'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
