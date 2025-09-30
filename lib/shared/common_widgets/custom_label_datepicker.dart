import 'package:flutter/material.dart';

import '../utils/app_color.dart';
import 'standard_text.dart';

// ignore: must_be_immutable
class CustomLabelDatePicker extends StatefulWidget {
  const CustomLabelDatePicker({
    super.key,
    required this.label,
    this.isEditable = true,
    this.inBetweenPadding = 10,
    this.padding = const EdgeInsets.all(0),
    this.selectedDate,
    this.valueChanged,
  });

  final String label;
  final bool isEditable;
  final double inBetweenPadding;
  final EdgeInsets padding;
  final DateTime? selectedDate;
  final Function(DateTime date)? valueChanged;

  @override
  State<CustomLabelDatePicker> createState() => _CustomLabelDatePickerState();
}

class _CustomLabelDatePickerState extends State<CustomLabelDatePicker> {
  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: widget.selectedDate,
        firstDate: DateTime.now(),
        lastDate: DateTime(2101));
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        if (widget.valueChanged != null) {
          widget.valueChanged!(picked);
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.selectedDate;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StandardText(
            label: widget.label,
            color: AppColor.blackColor,
            fontSize: 18,
            align: TextAlign.start,
            fontWeight: FontWeight.w400,
          ),
          SizedBox(height: widget.inBetweenPadding),
          customDatePicker()
        ],
      ),
    );
  }

  Widget customDatePicker() {
    return InkWell(
      onTap: !widget.isEditable
          ? null
          : () {
              _selectDate(context);
            },
      child: Container(
        height: 60,
        width: double.infinity,
        padding: const EdgeInsets.only(left: 10),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          border:
          widget.isEditable
              ? Border.all(color: AppColor.colorDFDFDFTrans, width: 1)
              : Border.all(color: Colors.grey, width: 0.0),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          _selectedDate != null
              ? (_selectedDate!.toString())
              : "Select Date",
          textAlign: TextAlign.left,
          style: widget.isEditable
              ? AppTextStyle.inputText
              : AppTextStyle.inputHintText,
        ),
      ),
    );
  }
}
