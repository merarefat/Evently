import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../Model/event.dart';
import '../../../Model/event-type.dart';
import '../../../providers/User_Provider.dart';
import '../../../providers/events_provider.dart';
import '../widgets/event_tap_widget.dart';
import '../../../core/utils/toast_Utils.dart';
import 'package:evently/gen_l10n/app_localizations.dart';
class EditEventScreen extends StatefulWidget {
  final Event event;

  const EditEventScreen({super.key, required this.event});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late DateTime selectedDate;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.event.title);
    descriptionController =
        TextEditingController(text: widget.event.description);
    selectedDate = widget.event.eventTime;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final eventTypes = EventType.getEventtype(context).sublist(1);
      selectedIndex =
          eventTypes.indexWhere((e) => e.name == widget.event.eventType);
      if (selectedIndex == -1) selectedIndex = 0;
      setState(() {});
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.read<UserProvider>();
    final eventProvider = context.read<EventsProvider>();
    final eventTypes = EventType.getEventtype(context).sublist(1);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.edit_event),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () =>
                _showDeleteDialog(eventProvider, userProvider),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                eventTypes[selectedIndex].imagePath,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              height: 50,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: eventTypes.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) => GestureDetector(
                  onTap: () => setState(() => selectedIndex = index),
                  child: EventTapWidget(
                    eventType: eventTypes[index],
                    isSlected: selectedIndex == index,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              AppLocalizations.of(context)!.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),

            TextField(
              controller: titleController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.edit_calendar),
                hintText:
                AppLocalizations.of(context)!.event_title,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              AppLocalizations.of(context)!.description,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),

            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText:
                AppLocalizations.of(context)!.event_description,
              ),
            ),

            const SizedBox(height: 20),

            _buildPickerRow(
              icon: Icons.calendar_month,
              label: AppLocalizations.of(context)!.event_date,
              value: DateFormat("dd MMM yyyy").format(selectedDate),
              onTap: _pickDate,
            ),

            const SizedBox(height: 15),

            _buildPickerRow(
              icon: Icons.access_time,
              label: AppLocalizations.of(context)!.event_time,
              value: DateFormat("hh:mm a").format(selectedDate),
              onTap: _pickTime,
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () async {
                widget.event.title = titleController.text;
                widget.event.description =
                    descriptionController.text;
                widget.event.eventTime = selectedDate;
                widget.event.eventType =
                    eventTypes[selectedIndex].name;
                widget.event.imgPath =
                    eventTypes[selectedIndex].imagePath;

                await eventProvider.updateEventInFirestore(
                    widget.event, userProvider.currentUser!.Id);

                if (mounted) {
                  ToastUtils.showSucces(
                      context,
                      AppLocalizations.of(context)!.success);
                  Navigator.pop(context);
                }
              },
              child: Text(
                  AppLocalizations.of(context)!.update_event),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPickerRow({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 10),
          Text(label,
              style: Theme.of(context).textTheme.bodyMedium),
          const Spacer(),
          Text(value,
              style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    var date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate:
      DateTime.now().subtract(const Duration(days: 365)),
      lastDate:
      DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> _pickTime() async {
    var time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(selectedDate),
    );
    if (time != null) {
      setState(() {
        selectedDate = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          time.hour,
          time.minute,
        );
      });
    }
  }

  void _showDeleteDialog(
      EventsProvider provider, UserProvider user) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title:
        Text(AppLocalizations.of(context)!.delete_event),
        content: Text(
            AppLocalizations.of(context)!.delete_confirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
            Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () async {
              await provider.deleteEventFromFirestore(
                  widget.event.Id,
                  user.currentUser!.Id);
              if (mounted) {
                Navigator.pop(context);
                Navigator.pop(context);
              }
            },
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}