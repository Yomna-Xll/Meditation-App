import 'package:flutter/material.dart';

const kBackgroundColor = Color(0xFFF8F8F8);
const kActiveIconColor = Color(0xFFE68342);
const kTextColor = Color(0xFF222B45);
const kBlueLightColor = Color(0xFFC7B8F5);
const kBlueColor = Color(0xFF817DC0);
const kShadowColor = Color(0xFFE6E6E6);


// قائمة لحفظ الرياضات المفضلة
List<Map<String, String>> favoriteExercises = [];

// قائمة لحفظ مهام اليوم (Today)
List<String> todayTasks = [];

// قائمة التمارين اللي المستخدم خلصها فعلاً
List<String> completedTasks = [];

bool isDarkMode = false;