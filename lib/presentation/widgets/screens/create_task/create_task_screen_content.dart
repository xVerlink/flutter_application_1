import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/assets/app_strings.dart';
import 'package:flutter_application_1/domain/model/task.dart';
import 'package:flutter_application_1/presentation/notifier/tasks_notifier.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CreateTaskScreenContent extends StatefulWidget {
  const CreateTaskScreenContent({super.key});

  @override
  State<CreateTaskScreenContent> createState() =>
      _CreateTaskScreenContentState();
}

class _CreateTaskScreenContentState extends State<CreateTaskScreenContent> {
  final TextEditingController _titleFieldController = TextEditingController();
  final TextEditingController _descriptionFieldController = TextEditingController();
  final TextEditingController _dateFieldController = TextEditingController();
  TaskStatus _status = TaskStatus.toDo;

  @override
  void dispose() {
    _titleFieldController.dispose();
    _descriptionFieldController.dispose();
    _dateFieldController.dispose();
    super.dispose();
  }

  void _setStatus(TaskStatus status) {
    setState(() {
      _status = status;
    });
  }

  Widget _buildTextField(int maxLines, TextEditingController controller) {
    return TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: AppStrings.createTaskDescriptionHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
                floatingLabelBehavior: FloatingLabelBehavior.never,
              ),
              maxLines: maxLines,
            );
  }

  Widget _buildCreateTaskButton() {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _titleFieldController,
      builder: (context, value, child) {
        final enabled = value.text.trim().isNotEmpty;

        return ElevatedButton(
          style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white
              ),
          onPressed: enabled ? _addTask : null,
          child: Text(AppStrings.createTask)
        );
      }
    );
  }

  void _addTask() {
    context.read<TasksNotifier>().addTask(
      title: _titleFieldController.text,
      description: _descriptionFieldController.text,
      createdAt: DateFormat('dd.MM.yyyy').format(DateTime.now()),
      deadline: _dateFieldController.text,
     status: _status
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(AppStrings.name),
            const SizedBox(height: 8),
            _buildTextField(1, _titleFieldController),
            const SizedBox(height: 32),
      
            Text(AppStrings.description),
            const SizedBox(height: 8),
            _buildTextField(5, _descriptionFieldController),
            const SizedBox(height: 32),
      
            Text(AppStrings.status),
            TaskStatusTabs(
              selected: _status,
              onChanged: _setStatus,
            ),
            const SizedBox(height: 32),
      
            Text(AppStrings.deadline),
            const SizedBox(height: 8),
            DateInputField(dateFieldController: _dateFieldController),
      
            SizedBox(height: 32),
            _buildCreateTaskButton()
          ],
        ),
    );
  }
}

class TaskStatusTabs extends StatelessWidget {
  final TaskStatus _selected;
  final ValueChanged<TaskStatus> onChanged;

  const TaskStatusTabs({
    required this._selected,
    required this.onChanged,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<TaskStatus>(
      segments: const [
        ButtonSegment(value: TaskStatus.toDo, label: Text(AppStrings.toDo)),
        ButtonSegment(
          value: TaskStatus.inProgress,
          label: Text(AppStrings.inProgress),
        ),
        ButtonSegment(value: TaskStatus.done, label: Text(AppStrings.done)),
      ],
      selected: {_selected},
      onSelectionChanged: (value) => onChanged(value.first),
      showSelectedIcon: false,
    );
  }
}

class DateInputField extends StatefulWidget {
  final TextEditingController dateFieldController;
  const DateInputField({required this.dateFieldController, super.key});

  @override
  State<DateInputField> createState() => _DateInputFieldState();
}

class _DateInputFieldState extends State<DateInputField> {
  final GlobalKey<FormFieldState<String>> _dateFieldKey =
      GlobalKey<FormFieldState<String>>();
  final DateFormat _dateFormat = DateFormat('dd.MM.yyyy');

  Future<void> _selectedDate() async {
    final now = DateUtils.dateOnly(DateTime.now());

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: DateTime(2099),
    );

    if (pickedDate != null) {
      setState(() {
        widget.dateFieldController.text = _dateFormat.format(pickedDate);
        _dateFieldKey.currentState?.didChange(widget.dateFieldController.text);
      });
    }
  }

  String? _validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.inputDate;
    }

    if (value.length != 10) {
      return AppStrings.enterTheCorrectDate;
    }

    try {
      final date = _dateFormat.parseStrict(value);

      final today = DateUtils.dateOnly(DateTime.now());

      if (date.isBefore(today)) {
        return AppStrings.dateCannotBeInThePast;
      }

      return null;
    } catch (e) {
      return AppStrings.enterTheCorrectDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: _dateFieldKey,
      controller: widget.dateFieldController,
      keyboardType: TextInputType.number,
      inputFormatters: [DateInputFormatter()],
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: AppStrings.inputDate,
        helperText: AppStrings.dateHelperText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        suffixIcon: IconButton(
          onPressed: _selectedDate,
          icon: const Icon(Icons.calendar_month_outlined),
        ),
      ),
      validator: _validateDate,
    );
  }
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digits = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    final StringBuffer buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) {
        buffer.write('.');
      }

      buffer.write(digits[i]);
    }

    final formattedString = buffer.toString();

    return TextEditingValue(
      text: formattedString,
      selection: TextSelection.collapsed(offset: formattedString.length),
    );
  }
}
