import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';

/// Opens the experience form after making sure the user is logged in.
///
/// Returns `true` when a new experience was saved.
Future<bool> openExperienceForm(BuildContext context) async {
  final loggedIn = await ensureLoggedIn(context);

  if (!loggedIn || !context.mounted) return false;

  final saved = await Navigator.push<bool>(
    context,
    MaterialPageRoute(builder: (context) => const ExperienceFormPage()),
  );

  return saved ?? false;
}

Future<void> openExperienceList(BuildContext context) {
  return Navigator.push<void>(
    context,
    MaterialPageRoute(builder: (context) => const ExperienceListScreen()),
  );
}

/// Used by the home page and drawer: shows the list after a successful save.
Future<void> addExperienceThenShowList(BuildContext context) async {
  final saved = await openExperienceForm(context);

  if (!saved || !context.mounted) return;

  await openExperienceList(context);
}
