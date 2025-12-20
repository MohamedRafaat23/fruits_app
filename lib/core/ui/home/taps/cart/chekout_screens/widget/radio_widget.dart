import 'package:flutter/material.dart';

class RadioWidget extends StatelessWidget {
  final String? image;
  final String title;
  final String value;
  final String? groupValue;
  final void Function(String?) onChanged;
  
  const RadioWidget({
    super.key,
    this.image,
    required this.title,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? const Color(0xff204F38) : Colors.grey.shade400,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: RadioListTile<String>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        activeColor: const Color(0xff204F38),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        title: Row(
          children: [
            if (image != null && image!.isNotEmpty)
              Image.asset(
                image!,
                width: 40,
                height: 30,
                fit: BoxFit.contain,
              ),
            if (image != null && image!.isNotEmpty)
              const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
