import 'package:flutter/material.dart';

class CustomDropdownDialogField extends StatefulWidget {
  final String? value;
  final String hintText;
  final List<String> items;
  final ValueChanged<String> onChanged;
  final double menuWidth;
  final EdgeInsetsGeometry menuMargin;

  const CustomDropdownDialogField({
    super.key,
    required this.value,
    required this.hintText,
    required this.items,
    required this.onChanged,
    this.menuWidth = 170,
    this.menuMargin = const EdgeInsets.only(left: 15, bottom: 15),
  });

  @override
  State<CustomDropdownDialogField> createState() =>
      _CustomDropdownDialogFieldState();
}

class _CustomDropdownDialogFieldState extends State<CustomDropdownDialogField> {
  bool _isMenuOpen = false;

  Future<void> _openMenu() async {
    setState(() {
      _isMenuOpen = true;
    });

    final String? chosenItem = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: widget.menuWidth,
            margin: widget.menuMargin,
            constraints: const BoxConstraints(maxHeight: 360),
            child: Material(
              color: const Color(0xFFB0BFA5),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              clipBehavior: Clip.antiAlias,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: widget.items.length,
                itemBuilder: (context, index) {
                  final item = widget.items[index];
                  return ListTile(
                    dense: true,
                    title: Text(
                      item,
                      textAlign: TextAlign.right,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      Navigator.pop(dialogContext, item);
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    );

    if (!mounted) return;

    setState(() {
      _isMenuOpen = false;
    });

    if (chosenItem != null) {
      widget.onChanged(chosenItem);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(5),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _openMenu,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  widget.value ?? widget.hintText,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                _isMenuOpen
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}