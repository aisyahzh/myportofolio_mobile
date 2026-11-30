import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/utils/date_format.dart';

/// Shows every field of a single [Education].
class EducationDetailScreen extends StatelessWidget {
  const EducationDetailScreen({required this.education, super.key});

  final Education education;

  @override
  Widget build(BuildContext context) {
    final thumbnail = education.thumbnail ?? '';
    final endedAt = education.endedAt;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Education Detail'),
        backgroundColor: const Color(0xFF500B1B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (thumbnail.isNotEmpty)
            Image.network(
              thumbnail,
              height: 200,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.broken_image_outlined, size: 64);
              },
            ),
          _DetailField(label: 'ID', value: education.id ?? '-'),
          _DetailField(label: 'Institution', value: education.institution),
          _DetailField(
            label: 'Degree',
            value: education.degree.isEmpty ? '-' : education.degree,
          ),
          _DetailField(label: 'Description', value: education.description),
          _DetailField(
            label: 'Thumbnail URL',
            value: thumbnail.isEmpty ? '-' : thumbnail,
          ),
          _DetailField(
            label: 'Start Date',
            value: formatDate(education.startedAt),
          ),
          _DetailField(
            label: 'End Date',
            value: endedAt == null ? 'Ongoing' : formatDate(endedAt),
          ),
          _DetailField(label: 'Stars', value: '${education.starCount}'),
          _DetailField(
            label: 'Starred by you',
            value: education.isStarred ? 'Yes' : 'No',
          ),
          _DetailField(
            label: 'Starred by',
            value: education.starredByNames.isEmpty
                ? '-'
                : education.starredByNames,
          ),
        ],
      ),
    );
  }
}

class _DetailField extends StatelessWidget {
  const _DetailField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: Theme.of(context).textTheme.labelLarge),
      subtitle: SelectableText(value),
    );
  }
}
