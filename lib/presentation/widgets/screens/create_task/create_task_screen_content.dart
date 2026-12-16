
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/assets/app_strings.dart';
import 'package:flutter_application_1/domain/model/task.dart';
import 'package:intl/intl.dart';

class CreateTaskScreenContent extends StatelessWidget {
  const CreateTaskScreenContent({super.key});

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
          TextField(
            decoration: const InputDecoration(
              hintText: AppStrings.createTaskTitleHint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              floatingLabelBehavior: FloatingLabelBehavior.never,
            ),
            maxLines: 1,
          ),
          const SizedBox(height: 32),

          Text(AppStrings.description),
          const SizedBox(height: 8),
          TextField(
            decoration: const InputDecoration(
              hintText: AppStrings.createTaskDescriptionHint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              floatingLabelBehavior: FloatingLabelBehavior.never,
            ),
            maxLines: 5,
          ),
          const SizedBox(height: 32),

          Text(AppStrings.status),
          const TaskStatusTabs(),
          const SizedBox(height: 32),

          Text(AppStrings.deadline),
          const SizedBox(height: 8),
          const DateInputField(),
          ElevatedButton(
            onPressed: () {},
            child: Text('Создать задачу')
          )
        ],
      ),
    );
  }
}

class TaskStatusTabs extends StatefulWidget {
  const TaskStatusTabs({super.key});

  @override
  State<TaskStatusTabs> createState() => _TaskStatusTabsState();
}

class _TaskStatusTabsState extends State<TaskStatusTabs> {
  TaskStatus selected = TaskStatus.toDo;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<TaskStatus>(
      segments: const [
        ButtonSegment(
          value: TaskStatus.toDo,
          label: Text(AppStrings.toDo),
        ),
        ButtonSegment(
          value: TaskStatus.inProgress,
          label: Text(AppStrings.inProgress),
        ),
        ButtonSegment(
          value: TaskStatus.done,
          label: Text(AppStrings.done),
        ),
      ],
      selected: {selected},
      onSelectionChanged: (value) {
        setState(() {
          selected = value.first;
        });
      },
      showSelectedIcon: false,
    );
  }
}

class DateInputField extends StatefulWidget {
  const DateInputField({super.key});

  @override
  State<DateInputField> createState() => _DateInputFieldState();
}

class _DateInputFieldState extends State<DateInputField> {
  final TextEditingController controller = TextEditingController();
  final DateFormat _dateFormat = DateFormat('dd.MM.yyyy');

  final GlobalKey<FormFieldState<String>> _fieldKey = GlobalKey<FormFieldState<String>>();

  DateTime? selectedDate;

  Future<void> _selectedDate() async {
    final now = DateUtils.dateOnly(DateTime.now());

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: DateTime(2099),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
        controller.text = _dateFormat.format(pickedDate);
      });

      _fieldKey.currentState?.didChange(controller.text);
    }
  }

  String? _validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.inputDate;
    }

    if (value.length != 10) {
      return null;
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

  void _onDateChanged(String value) {
    if (value.length == 10) {
      try {
        final date = _dateFormat.parseStrict(value);

        selectedDate = date;
      } catch (e) {
        selectedDate = null;
      }
    } else {
      selectedDate = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: _fieldKey,
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        DateInputFormatter(),
      ],
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: AppStrings.inputDate,
        helperText: AppStrings.dateHelperText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        suffixIcon: IconButton(
          onPressed: _selectedDate,
          icon: const Icon(Icons.calendar_month_outlined),
        ),
      ),
      validator: _validateDate,
      onChanged: _onDateChanged,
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
      selection: TextSelection.collapsed(
        offset: formattedString.length,
      ),
    );
  }
}
