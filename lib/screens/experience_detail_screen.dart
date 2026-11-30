import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/utils/date_format.dart';

/// Shows every field of a single [Experience].
class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({required this.experience, super.key});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final thumbnail = experience.thumbnail ?? '';
    final endedAt = experience.endedAt;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Experience Detail'),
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
          _DetailField(label: 'ID', value: experience.id ?? '-'),
          _DetailField(label: 'Title', value: experience.title),
          _DetailField(label: 'Role', value: experience.role),
          _DetailField(label: 'Description', value: experience.description),
          _DetailField(label: 'Category', value: experience.categoryLabel),
          _DetailField(
            label: 'Thumbnail URL',
            value: thumbnail.isEmpty ? '-' : thumbnail,
          ),
          _DetailField(
            label: 'Start Date',
            value: formatDate(experience.startedAt),
          ),
          _DetailField(
            label: 'End Date',
            value: endedAt == null ? 'Ongoing' : formatDate(endedAt),
          ),
          _DetailField(label: 'Stars', value: '${experience.starCount}'),
          _DetailField(
            label: 'Starred by you',
            value: experience.isStarred ? 'Yes' : 'No',
          ),
          _DetailField(
            label: 'Starred by',
            value: experience.starredByNames.isEmpty
                ? '-'
                : experience.starredByNames,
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
