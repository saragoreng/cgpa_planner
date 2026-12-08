import 'package:flutter/material.dart';

import '../models/course.dart';
import '../services/gpa.dart'; // grades list

/// Add/edit form. Owner: Alya Balqis.
///
/// course == null  -> add mode: on Save, create a new Course with a new id.
/// course != null  -> edit mode: fields are pre-filled, on Save use
///     widget.course!.copyWith(...) so the id stays the same.
/// Either way, finish with Navigator.pop(context, theCourse).
class CourseFormScreen extends StatefulWidget {
  final Course? course;

  const CourseFormScreen({super.key, this.course});

  @override
  State<CourseFormScreen> createState() => _CourseFormScreenState();
}

class _CourseFormScreenState extends State<CourseFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _codeCtrl;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _creditCtrl;
  late final TextEditingController _semesterCtrl;
  String? _grade;

  bool get _isEdit => widget.course != null;

  @override
  void initState() {
    super.initState();
    final c = widget.course;
    _codeCtrl = TextEditingController(text: c?.code ?? '');
    _nameCtrl = TextEditingController(text: c?.name ?? '');
    _creditCtrl = TextEditingController(
      text: c == null ? '' : formatCh(c.creditHours),
    );
    _semesterCtrl = TextEditingController(text: c?.semester ?? '');
    _grade = c?.grade;
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    _nameCtrl.dispose();
    _creditCtrl.dispose();
    _semesterCtrl.dispose();
    super.dispose();
  }

  // ---------- validation ----------
  String? _required(String? v, String label) =>
      (v == null || v.trim().isEmpty) ? '$label is required' : null;

  String? _validateCredit(String? v) {
    if (v == null || v.trim().isEmpty) return 'Credit hours is required';
    final n = double.tryParse(v.trim());
    if (n == null) return 'Enter a number, e.g. 3 or 0.5';
    if (n <= 0 || n > 10) return 'Must be more than 0 and at most 10';
    return null;
  }

  // Format: "1 2026/2027"
  String? _validateSemester(String? v) {
    if (v == null || v.trim().isEmpty) return 'Semester is required';
    final m = RegExp(r'^([1-3]) (\d{4})/(\d{4})$').firstMatch(v.trim());
    if (m == null) return 'Use format: 1 2026/2027';
    if (int.parse(m.group(3)!) != int.parse(m.group(2)!) + 1) {
      return 'Second year must follow the first, e.g. 2026/2027';
    }
    return null;
  }

  // ---------- save ----------
  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final code = _codeCtrl.text.trim().toUpperCase();
    final name = _nameCtrl.text.trim();
    final credit = double.parse(_creditCtrl.text.trim());
    final semester = _semesterCtrl.text.trim();

    final Course result;
    if (_isEdit) {
      result = widget.course!.copyWith(
        code: code,
        name: name,
        creditHours: credit,
        grade: _grade,
        semester: semester,
      );
    } else {
      result = Course(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        code: code,
        name: name,
        creditHours: credit,
        grade: _grade!,
        semester: semester,
      );
    }

    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit course' : 'Add course')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _codeCtrl,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(
                  labelText: 'Course code',
                  hintText: 'CSCD 2311',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => _required(v, 'Course code'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Course name',
                  hintText: 'Mobile App Development',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => _required(v, 'Course name'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _creditCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Credit hours',
                  hintText: '3',
                  border: OutlineInputBorder(),
                ),
                validator: _validateCredit,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _grade,
                decoration: const InputDecoration(
                  labelText: 'Grade',
                  border: OutlineInputBorder(),
                ),
                items: grades
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => setState(() => _grade = v),
                validator: (v) => v == null ? 'Please select a grade' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _semesterCtrl,
                decoration: const InputDecoration(
                  labelText: 'Semester',
                  hintText: '1 2026/2027',
                  border: OutlineInputBorder(),
                ),
                validator: _validateSemester,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _save,
                  child: Text(_isEdit ? 'Save changes' : 'Add course'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
