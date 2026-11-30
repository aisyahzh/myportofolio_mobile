import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/utils/date_format.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';

class EducationFormPage extends StatefulWidget {
  const EducationFormPage({super.key});

  @override
  State<EducationFormPage> createState() => _EducationFormPageState();
}

class _EducationFormPageState extends State<EducationFormPage> {
  final _formKey = GlobalKey<FormState>();

  String _institution = "";
  String _degree = "";
  String _description = "";
  String _thumbnail = "";
  String _startedAt = "";
  String _endedAt = "";

  bool _showStartDateError = false;
  bool _isSubmitting = false;

  bool _isValidUrl(String value) {
    final uri = Uri.tryParse(value.trim());

    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.hasAuthority &&
        uri.host.isNotEmpty;
  }

  Future<void> _selectStartDate() async {
    final DateTime now = DateTime.now();

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: now,
    );

    if (pickedDate != null) {
      setState(() {
        _startedAt = formatDate(pickedDate);
        _showStartDateError = false;

        if (_endedAt.isNotEmpty &&
            DateTime.parse(_endedAt).isBefore(pickedDate)) {
          _endedAt = "";
        }
      });
    }
  }

  Future<void> _selectEndDate() async {
    final DateTime now = DateTime.now();

    final DateTime startDate = _startedAt.isEmpty
        ? DateTime(2000)
        : DateTime.parse(_startedAt);

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: startDate,
      lastDate: now,
    );

    if (pickedDate != null) {
      setState(() {
        _endedAt = formatDate(pickedDate);
      });
    }
  }

  Future<void> _saveForm() async {
    if (_isSubmitting) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_startedAt.isEmpty) {
      setState(() {
        _showStartDateError = true;
      });
      return;
    }

    if (_endedAt.isNotEmpty &&
        DateTime.parse(_endedAt).isBefore(DateTime.parse(_startedAt))) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("End Date cannot be before Start Date.")),
      );
      return;
    }

    final authState = context.read<AuthState>();
    final apiClient = context.read<ApiClient>();

    // Pastikan pengguna sudah login.
    final loggedIn = await ensureLoggedIn(context);
    final token = authState.token;

    if (!loggedIn || token == null || !mounted) return;

    // Buat object Education sesuai model Django.
    final newEducation = Education(
      institution: _institution.trim(),
      degree: _degree.trim(),
      description: _description.trim(),
      thumbnail: _thumbnail.trim().isEmpty ? null : _thumbnail.trim(),
      startedAt: _parseUtcDate(_startedAt),
      endedAt: _endedAt.isEmpty ? null : _parseUtcDate(_endedAt),
    );

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Kirim data Education ke backend.
      await apiClient.createEducation(newEducation, token: token);
    } on ApiException catch (e) {
      if (!mounted) return;

      setState(() {
        _isSubmitting = false;
      });

      if (e.statusCode == 401) {
        // Token sudah tidak valid: hapus sesi lalu minta login kembali.
        authState.clearSession();
        _showMessage("Session expired. Please login again.");
        await ensureLoggedIn(context);
      } else if (e.statusCode == 403) {
        _showMessage("Only the portfolio owner can add educations.");
      } else {
        _showMessage("Failed to save (${e.statusCode}): ${e.message}");
      }
      return;
    } on Exception catch (e) {
      if (!mounted) return;

      setState(() {
        _isSubmitting = false;
      });

      _showMessage("Failed to save education: $e");
      return;
    }

    if (!mounted) return;

    // Tampilkan konfirmasi, lalu kembali agar daftar bisa disegarkan.
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Education Saved!"),
          content: Text("${newEducation.institution} has been saved."),
          actions: [
            TextButton(
              child: const Text("OK"),
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    Navigator.pop(context, true);
  }

  DateTime _parseUtcDate(String date) => DateTime.parse("${date}T00:00:00Z");

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Add Education Form')),
        backgroundColor: const Color(0xFF500B1B),
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Institution
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter institution name",
                    labelText: "Institution",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) {
                    _institution = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Institution cannot be empty!";
                    }
                    return null;
                  },
                ),
              ),

              // Degree
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter degree or program",
                    labelText: "Degree",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) {
                    _degree = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Degree cannot be empty!";
                    }
                    return null;
                  },
                ),
              ),

              // Description
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: "Describe your education",
                    labelText: "Description",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) {
                    _description = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Description cannot be empty!";
                    }
                    return null;
                  },
                ),
              ),

              // Thumbnail URL
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter thumbnail URL (optional)",
                    labelText: "Thumbnail URL",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) {
                    _thumbnail = value;
                  },
                  validator: (value) {
                    final trimmedValue = value?.trim() ?? "";

                    if (trimmedValue.isNotEmpty && !_isValidUrl(trimmedValue)) {
                      return "Enter a valid HTTP or HTTPS URL!";
                    }

                    return null;
                  },
                ),
              ),

              // Start Date
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      title: const Text("Start Date"),
                      subtitle: Text(
                        _startedAt.isEmpty ? "Select start date" : _startedAt,
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                        side: const BorderSide(color: Colors.grey),
                      ),
                      onTap: _isSubmitting ? null : _selectStartDate,
                    ),
                    if (_showStartDateError)
                      const Padding(
                        padding: EdgeInsets.only(left: 12.0, top: 4.0),
                        child: Text(
                          "Start Date is required!",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
              ),

              // End Date
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  title: const Text("End Date"),
                  subtitle: Text(
                    _endedAt.isEmpty ? "Select end date (optional)" : _endedAt,
                  ),
                  trailing: const Icon(Icons.calendar_today),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                    side: const BorderSide(color: Colors.grey),
                  ),
                  onTap: _isSubmitting ? null : _selectEndDate,
                ),
              ),

              // Save Button
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF500B1B),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _isSubmitting ? null : _saveForm,
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text('Save'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
