part of '../add_history_page.dart';

class _CaloriesPickerDialog extends StatefulWidget {
  final int initial;
  const _CaloriesPickerDialog({required this.initial, Key? key})
    : super(key: key);

  @override
  __CaloriesPickerDialogState createState() => __CaloriesPickerDialogState();
}

class __CaloriesPickerDialogState extends State<_CaloriesPickerDialog> {
  late int _current;

  @override
  void initState() {
    super.initState();
    _current = widget.initial;
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: const Text('Select calories'),
      content: SizedBox(
        height: 120,
        child: CupertinoPicker(
          backgroundColor: Colors.white,
          itemExtent: 32,
          onSelectedItemChanged: (i) => setState(() => _current = i * 10),
          children: List.generate(201, (i) => Center(child: Text('${i * 10}'))),
        ),
      ),
      actions: [
        CupertinoDialogAction(
          child: const Text('Cancel'),
          onPressed: () => Navigator.pop(context),
        ),
        CupertinoDialogAction(
          child: const Text('OK'),
          onPressed: () => Navigator.pop(context, _current),
        ),
      ],
    );
  }
}
