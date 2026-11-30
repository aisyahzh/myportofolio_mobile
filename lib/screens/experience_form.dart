import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/utils/date_format.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';

class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({super.key});

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();

  String _title = "";
  String _role = "";
  String _description = "";
  String _category = "organization";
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
    final now = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: now,
    );

    if (pickedDate == null) return;

    setState(() {
      _startedAt = formatDate(pickedDate);
      _showStartDateError = false;

      // Jika End Date lebih awal dari Start Date,
      // kosongkan End Date agar pengguna memilih ulang.
      if (_endedAt.isNotEmpty &&
          DateTime.parse(_endedAt).isBefore(pickedDate)) {
        _endedAt = "";
      }
    });
  }

  Future<void> _selectEndDate() async {
    final now = DateTime.now();

    final startDate = _startedAt.isEmpty
        ? DateTime(2000)
        : DateTime.parse(_startedAt);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: startDate,
      lastDate: now,
    );

    if (pickedDate == null) return;

    setState(() {
      _endedAt = formatDate(pickedDate);
    });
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

    // Buat object Experience sesuai model Django.
    final newExperience = Experience(
      title: _title.trim(),
      role: _role.trim(),
      description: _description.trim(),
      category: _category,
      thumbnail: _thumbnail.trim().isEmpty ? null : _thumbnail.trim(),
      startedAt: _parseUtcDate(_startedAt),
      endedAt: _endedAt.isEmpty ? null : _parseUtcDate(_endedAt),
    );

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Kirim data Experience ke backend.
      await apiClient.createExperience(newExperience, token: token);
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
        _showMessage("Only the portfolio owner can add experiences.");
      } else {
        _showMessage("Failed to save (${e.statusCode}): ${e.message}");
      }
      return;
    } on Exception catch (e) {
      if (!mounted) return;

      setState(() {
        _isSubmitting = false;
      });

      _showMessage("Failed to save experience: $e");
      return;
    }

    if (!mounted) return;

    // Tampilkan konfirmasi, lalu kembali agar daftar bisa disegarkan.
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Experience Saved!"),
          content: Text("${newExperience.title} has been saved."),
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
        title: const Center(child: Text("Add Experience Form")),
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
              // Experience Title
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter experience title",
                    labelText: "Experience Title",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) {
                    _title = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Experience title cannot be empty!";
                    }
                    return null;
                  },
                ),
              ),

              // Role
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter your role",
                    labelText: "Role",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) {
                    _role = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Role cannot be empty!";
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
                    hintText: "Describe your experience",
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

              // Category
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Category",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  initialValue: _category,
                  items: experienceCategories.entries.map((category) {
                    return DropdownMenuItem<String>(
                      value: category.key,
                      child: Text(category.value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    if (newValue != null) {
                      setState(() {
                        _category = newValue;
                      });
                    }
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
                        : const Text("Save"),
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
