import 'package:flutter/services.dart';

class CpfInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String numbers = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (numbers.length > 11) numbers = numbers.substring(0, 11);

    String formatted = '';

    for (int i = 0; i < numbers.length; i++) {
      if (i == 3 || i == 6) formatted += '.';
      if (i == 9) formatted += '-';
      formatted += numbers[i];
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class TelefoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String numbers = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (numbers.length > 11) numbers = numbers.substring(0, 11);

    String formatted = '';

    if (numbers.isNotEmpty) {
      formatted += '(';
    }

    for (int i = 0; i < numbers.length; i++) {
      if (i == 2) formatted += ') ';
      if (i == 7) formatted += '-';
      formatted += numbers[i];
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}