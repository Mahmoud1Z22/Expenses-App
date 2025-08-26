import 'package:flutter/material.dart';
import 'package:flutter_app/widgets/expenses.dart';


var kColorSchema = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 96, 59, 181),
  );
var kDarkColorSchema = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 5, 99, 125),
  );


void main (){
  runApp(
    MaterialApp(
      darkTheme: ThemeData.dark().copyWith(
        useMaterial3: true,
        colorScheme: kDarkColorSchema,
        
      ),
      theme: ThemeData().copyWith(
        useMaterial3: true,
        colorScheme: kColorSchema,
        appBarTheme: AppBarTheme(
          backgroundColor: kColorSchema.onPrimaryContainer,
          foregroundColor: kColorSchema.primaryContainer,
        ),
        elevatedButtonTheme:ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kColorSchema.primaryContainer
          )
        ),
        textTheme: ThemeData().textTheme.copyWith(
          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: kColorSchema.onSecondaryContainer,
          )
        )
      ),
      themeMode: ThemeMode.system,
      home: Expenses(),
    )
  );
}