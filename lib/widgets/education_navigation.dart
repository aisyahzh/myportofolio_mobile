import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/education_form.dart';
import 'package:myportofolio_mobile/screens/education_list_screen.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';

/// Opens the education form after making sure the user is logged in.
///
/// Returns `true` when a new education was saved.
Future<bool> openEducationForm(BuildContext context) async {
  final loggedIn = await ensureLoggedIn(context);

  if (!loggedIn || !context.mounted) return false;

  final saved = await Navigator.push<bool>(
    context,
    MaterialPageRoute(builder: (context) => const EducationFormPage()),
  );

  return saved ?? false;
}

Future<void> openEducationList(BuildContext context) {
  return Navigator.push<void>(
    context,
    MaterialPageRoute(builder: (context) => const EducationListScreen()),
  );
}

/// Used by the home page and drawer: shows the list after a successful save.
Future<void> addEducationThenShowList(BuildContext context) async {
  final saved = await openEducationForm(context);

  if (!saved || !context.mounted) return;

  await openEducationList(context);
}
