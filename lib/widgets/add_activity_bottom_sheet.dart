import 'package:flutter/material.dart';

class AddActivityBottomSheet
    extends StatefulWidget {
  const AddActivityBottomSheet({
    super.key,
  });

  @override
  State<AddActivityBottomSheet>
  createState() =>
      _AddActivityBottomSheetState();
}

class _AddActivityBottomSheetState
    extends State<
        AddActivityBottomSheet> {

  String selectedWorkout =
      "Running";

  final TextEditingController
  durationController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.all(20),
      child: Column(
        mainAxisSize:
        MainAxisSize.min,
        children: [
          const Text(
            "Add Activity",
            style: TextStyle(
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          DropdownButtonFormField<
              String>(
            value: selectedWorkout,
            items: const [
              DropdownMenuItem(
                value: "Running",
                child: Text(
                    "Running"),
              ),
              DropdownMenuItem(
                value: "Cycling",
                child: Text(
                    "Cycling"),
              ),
              DropdownMenuItem(
                value: "Yoga",
                child:
                Text("Yoga"),
              ),
              DropdownMenuItem(
                value: "Walking",
                child: Text(
                    "Walking"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                selectedWorkout =
                value!;
              });
            },
          ),

          const SizedBox(height: 15),

          TextField(
            controller:
            durationController,
            keyboardType:
            TextInputType
                .number,
            decoration:
            const InputDecoration(
              labelText:
              "Duration (Min)",
              border:
              OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(
                    context);

                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Activity Added",
                    ),
                  ),
                );
              },
              child: const Text(
                  "Save Activity"),
            ),
          ),
        ],
      ),
    );
  }
}