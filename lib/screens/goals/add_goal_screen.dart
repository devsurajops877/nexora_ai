import 'package:flutter/material.dart';
import '../../models/goal_model.dart';
import '../../services/goals/goal_service.dart';

class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();

  GoalType _type = GoalType.daily;
  GoalCategory _category = GoalCategory.career;
  DateTime _deadline = DateTime.now().add(const Duration(days: 7));
  bool _reminder = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Goal")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: "Goal title"),
                validator: (v) =>
                    v!.isEmpty ? "Title required" : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField(
                value: _type,
                items: GoalType.values
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e.name),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => _type = v!),
                decoration: const InputDecoration(labelText: "Goal type"),
              ),
              SwitchListTile(
                title: const Text("Reminder"),
                value: _reminder,
                onChanged: (v) => setState(() => _reminder = v),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveGoal,
                child: const Text("Save Goal"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveGoal() {
    if (!_formKey.currentState!.validate()) return;

    final goal = GoalModel(
      id: '',
      title: _titleCtrl.text,
      type: _type,
      category: _category,
      target: 100,
      progress: 0,
      deadline: _deadline,
      reminder: _reminder,
    );

    GoalService.addGoal("demo-user", goal);
    Navigator.pop(context);
  }
}

