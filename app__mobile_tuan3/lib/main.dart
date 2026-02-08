import 'package:app__mobile_tuan3/bai5.dart';
import 'package:app__mobile_tuan3/student_bttl_bai1.dart';
import 'package:app__mobile_tuan3/teacher_bttl_bai1.dart';
import 'package:app__mobile_tuan3/bai2.dart';
import 'package:flutter/material.dart';
import 'package:app__mobile_tuan3/bai3.dart';
import 'package:app__mobile_tuan3/bai4.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentScreen(),
    );
  }
}
/*
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TeacherScreen(),
    );
  }
}
*/
//Bài 2
/*
void main() {
  runApp(const MyApp());
}

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DeTaiScreen(),
    );
  }
}


//Bài 3
/*
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductScreen(),
    );
  }
}


//Bài 4
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NhomScreen(),
    );
  }
}


//Bài 5
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GioiThieuNganhScreen(),
    );
  }
}
*/
*/