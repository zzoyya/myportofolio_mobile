import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationDetailScreen extends StatelessWidget {
  const EducationDetailScreen({super.key, required this.education});

  final Education education;

  String formatDate(DateTime? date) {
    if (date == null) return '-';

    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Education Detail')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              education.institution,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            const Text('Degree', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(education.degree),
            const SizedBox(height: 16),
            const Text(
              'Description',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(education.description),
            const SizedBox(height: 16),
            const Text(
              'Start Date',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(formatDate(education.startedAt)),
            const SizedBox(height: 16),
            const Text(
              'End Date',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(formatDate(education.endedAt)),
          ],
        ),
      ),
    );
  }
}
