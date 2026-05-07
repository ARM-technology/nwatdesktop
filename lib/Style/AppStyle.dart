import 'package:flutter/material.dart';


class Appstyle {

 Decoration card(){
   return BoxDecoration(
     color: Color(0xFF303030).withOpacity(0.1),
     borderRadius: BorderRadiusGeometry.circular(8),
     boxShadow: [
       BoxShadow(
         color: Colors.black.withOpacity(0.1), // ظل خفيف جداً
         blurRadius: 20, // تمويه عالي ليعطي نعومة
         spreadRadius: 5, // انتشار بسيط
         offset: Offset(0, 10), // الإزاحة للأسفل
       ),
     ],


   );
 }

 Decoration cardCounterScreen(){
   return BoxDecoration(
     color: Color(0xFF919191),
     borderRadius: BorderRadiusGeometry.circular(8),
     boxShadow: [
       BoxShadow(
         color: Colors.black.withOpacity(0.2), // ظل خفيف جداً
         blurRadius: 20, // تمويه عالي ليعطي نعومة
         spreadRadius: 5, // انتشار بسيط
         offset: Offset(0, 10), // الإزاحة للأسفل

       ),
     ],


   );

 }


 InputDecoration TextField_Style(String hinttext){
   return InputDecoration(
     border: OutlineInputBorder(borderRadius: BorderRadius.circular(6),
     borderSide: BorderSide(
       color: Color(0xFF2081C3)
     )
     ),

     filled: true,
     fillColor: Color(0xFFF7F9F9),
     hintText: hinttext ,


   );
 }

 InputDecoration TextFieldBirthDate_Style(String hinttext){
   if (hinttext.isEmpty){
     hinttext = "تاريخ الميلاد";
   }
   return InputDecoration(
     border: OutlineInputBorder(borderRadius: BorderRadius.circular(6),
         borderSide: BorderSide(
             color: Color(0xFFD99AC5)
         )
     ),

     filled: true,
     fillColor: Color(0xFFF7F9F9),
     hintText: hinttext ,


   );
 }


Widget DividerLine(){
   return Divider(
     color: Color(0xFF02111B),
     thickness: 2,
     indent: 2,
     endIndent: 2,
   );
}

TextStyle TitleText(){
   return TextStyle(
     color: Color(0xFF000000),
     fontSize: 35 ,
   );
}

}