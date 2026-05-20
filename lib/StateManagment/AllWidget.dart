import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../Style/AppStyle.dart';

class Allwidget {

  TextField Box_1(String hintText , TextEditingController controllText){
    return TextField(textDirection: TextDirection.rtl,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[50],
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16.0,
          horizontal: 20.0,
        ),
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.black38),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(
            color: Colors.black12,
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(
            color: Colors.blueAccent,
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 2.0,
          ),
        ),
      ),
controller: controllText,

    );
  }



  Widget boxNumber(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      textDirection: TextDirection.rtl,
      // 1. تغيير لوحة المفاتيح لدعم العلامة العشرية
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        // 2. السماح بالأرقام ونقطة عشرية واحدة فقط
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
      ],
      decoration: Appstyle().TextFieldBirthDate_Style(label),
    );
  }



  Widget buildCustomDropdown<T>({
    required String label,               // النص اللي يظهر (Label)
    required T? value,                   // القيمة المختارة الحالية
    required Map<T, dynamic> dataMap,    // الماب اللي بنجيب منها البيانات
    required String Function(T key) itemLabelBuilder, // كيف شكل النص اللي بيظهر داخل الخيارات
    required void Function(T? newValue) onChanged,    // وش يصير لما نختار
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      decoration: Appstyle().TextField_Style(label),
      isExpanded: true,
      items: dataMap.keys.map((T key) {
        return DropdownMenuItem<T>(
          value: key,
          child: Text(itemLabelBuilder(key), textDirection: TextDirection.rtl),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }


}