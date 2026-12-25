import 'package:material_ui/material_ui.dart';

import 'data/seed_data.dart';
import 'screens/home_shell.dart';
import 'state/school_state.dart';
import 'theme/app_theme.dart';

/// Root MaterialApp configured with reactive theme mode and SchoolScope state.
class SchoolApp extends StatefulWidget {
  const SchoolApp({super.key, this.initialState});

  final SchoolState? initialState;

  @override
  State<SchoolApp> createState() => _SchoolAppState();
}

class _SchoolAppState extends State<SchoolApp> {
  late final SchoolState _state = widget.initialState ?? SchoolState();

  @override
  void dispose() {
    if (widget.initialState == null) {
      _state.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SchoolScope(
      state: _state,
      child: ListenableBuilder(
        listenable: _state,
        builder: (context, _) {
          return MaterialApp(
            title: SeedData.schoolName,
            debugShowCheckedModeBanner: false,
            themeMode: _state.themeMode,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            home: const HomeShell(),
          );
        },
      ),
    );
  }
}
