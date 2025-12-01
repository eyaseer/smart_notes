import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'services/database_service.dart';
import 'screens/home_screen.dart';
import 'screens/add_note_screen.dart';
import 'screens/view_note_screen.dart';
import 'screens/edit_note_screen.dart';
import 'models/note_model.dart';
import 'utils/colors.dart';

void main() async {
  // Initialize Hive database
  final dbService = DatabaseService();
  await dbService.init();

  runApp(MyApp(dbService: dbService));
}

class MyApp extends StatefulWidget {
  final DatabaseService dbService;

  const MyApp({Key? key, required this.dbService}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Notes',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: AppColors.lightPrimary,
        scaffoldBackgroundColor: AppColors.lightBackground,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.lightBackground,
          foregroundColor: AppColors.lightText,
          elevation: 0,
          centerTitle: false,
        ),
        textTheme: GoogleFonts.poppinsTextTheme().copyWith(
          headlineLarge: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.lightText,
          ),
          headlineMedium: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.lightText,
          ),
          bodyMedium: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.lightText,
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: AppColors.lightPrimary,
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: AppColors.darkPrimary,
        scaffoldBackgroundColor: AppColors.darkBackground,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.darkBackground,
          foregroundColor: AppColors.darkText,
          elevation: 0,
          centerTitle: false,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme)
            .copyWith(
          headlineLarge: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.darkText,
          ),
          headlineMedium: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.darkText,
          ),
          bodyMedium: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.darkText,
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: AppColors.darkPrimary,
          foregroundColor: AppColors.darkBackground,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(dbService: widget.dbService),
        '/add_note': (context) => AddNoteScreen(
          dbService: widget.dbService,
        ),
        '/view_note': (context) {
          final note = ModalRoute.of(context)?.settings.arguments as Note?;
          return note != null ? ViewNoteScreen(note: note) : HomeScreen(dbService: widget.dbService);
        },
        '/edit_note': (context) {
          final note = ModalRoute.of(context)?.settings.arguments as Note?;
          return note != null
              ? EditNoteScreen(
            note: note,
            dbService: widget.dbService,
          )
              : HomeScreen(dbService: widget.dbService);
        },
      },
    );
  }
}
