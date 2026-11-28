import 'package:flutter/material.dart';

enum AdminFilter { all, pending, done }

class AdminFilters extends StatelessWidget {
  final Set<AdminFilter> selected;
  final ValueChanged<Set<AdminFilter>> onChanged;

  const AdminFilters({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<AdminFilter>(
      segments: const [
        ButtonSegment(value: AdminFilter.all, label: Text('الكل')),
        ButtonSegment(
          value: AdminFilter.pending,
          label: Text('قيد الانتظار'),
          icon: Icon(Icons.bolt_outlined),
        ),
        ButtonSegment(
          value: AdminFilter.done,
          label: Text('منتهية'),
          icon: Icon(Icons.check_circle_outline),
        ),
      ],
      selected: selected,
      onSelectionChanged: onChanged,
    );
  }
}
