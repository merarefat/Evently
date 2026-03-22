import 'package:evently/Model/event.dart';
import 'package:evently/Ui/add_event/widgets/Data_And_Time_Widget.dart';
import 'package:evently/Ui/auth/widght/custom_text_form_field.dart';
import 'package:evently/Ui/auth/widght/custome_Button.dart';
import 'package:evently/core/AppColor.dart';
import 'package:evently/core/utils/firebase_Utils.dart';
import 'package:evently/core/utils/toast_Utils.dart';
import 'package:evently/gen_l10n/app_localizations.dart';
import 'package:evently/providers/User_Provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../Model/event-type.dart';
import '../../../core/AppRoute.dart';
import '../../../generated/assets.dart';
import '../../../providers/events_provider.dart';
import '../widgets/event_tap_widget.dart';
class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  DateTime? selectedDate;
  String? formattedDate;

  int selectedIndex = 0;

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final eventTypes = EventType.getEventtype(context).sublist(1);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.addevent),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Image.asset(
                  eventTypes[selectedIndex].imagePath,
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 70,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (_, index) => GestureDetector(
                    onTap: () =>
                        setState(() => selectedIndex = index),
                    child: EventTapWidget(
                      eventType: eventTypes[index],
                      isSlected: selectedIndex == index,
                    ),
                  ),
                  separatorBuilder: (_, __) =>
                  const SizedBox(width: 10),
                  itemCount: eventTypes.length,
                ),
              ),

              const SizedBox(height: 10),

              Text(AppLocalizations.of(context)!.title,
                  style:
                  Theme.of(context).textTheme.titleMedium),

              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText:
                  AppLocalizations.of(context)!.event_title,
                ),
              ),

              const SizedBox(height: 10),

              Text(AppLocalizations.of(context)!.description,
                  style:
                  Theme.of(context).textTheme.titleMedium),

              TextField(
                controller: descriptionController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText:
                  AppLocalizations.of(context)!
                      .event_description,
                ),
              ),

              const SizedBox(height: 10),

              ListTile(
                leading: const Icon(Icons.calendar_month),
                title: Text(
                    AppLocalizations.of(context)!.event_date),
                trailing: Text(
                  formattedDate ??
                      AppLocalizations.of(context)!
                          .choose_date,
                ),
                onTap: _pickDate,
              ),

              ListTile(
                leading: const Icon(Icons.access_time),
                title: Text(
                    AppLocalizations.of(context)!.event_time),
                trailing: Text(
                    AppLocalizations.of(context)!
                        .choose_time),
                onTap: _pickTime,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _addEvent,
                child:
                Text(AppLocalizations.of(context)!.addevent),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addEvent() async {
    final eventTypes =
    EventType.getEventtype(context).sublist(1);

    final userProvider = context.read<UserProvider>();

    Event event = Event(
      description: descriptionController.text,
      title: titleController.text,
      imgPath: eventTypes[selectedIndex].imagePath,
      eventTime: selectedDate ?? DateTime.now(),
      eventType: eventTypes[selectedIndex].name,
    );

    await FirebaseUtils.addEventToFirestore(
        event, userProvider.currentUser!.Id);

    ToastUtils.showSucces(
        context, AppLocalizations.of(context)!.success);

    Navigator.pop(context);
  }

  Future<void> _pickDate() async {
    var date = await showDatePicker(
      context: context,
      firstDate:
      DateTime.now().subtract(const Duration(days: 365)),
      lastDate:
      DateTime.now().add(const Duration(days: 365)),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      selectedDate = date;
      formattedDate = DateFormat('dd MMM yyyy').format(date);
      setState(() {});
    }
  }

  Future<void> _pickTime() async {
    await showTimePicker(
        context: context, initialTime: TimeOfDay.now());
  }
}