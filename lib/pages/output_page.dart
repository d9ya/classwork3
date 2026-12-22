
import 'package:classwork3/models/student.dart';
import 'package:material_ui/material_ui.dart';

class OutputPage extends StatefulWidget {
  const OutputPage({
    super.key,
    required this.lstStudents,
  });

  final List<Student> lstStudents;

  @override
  State<OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<OutputPage> {

  late List<Student> lstStudents;

  @override
  void initState() {
    super.initState();
    lstStudents = List.from(widget.lstStudents);
  }

  // AlertDialog for deleting student
  _showAlertDialog(BuildContext context, Student student) {

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: const Text("Delete ?"),

      content: Text(
        "Are you sure you want to delete ${student.fname} ??",
      ),

      actions: [

        TextButton(
          child: const Text("No"),
          onPressed: () {
            Navigator.pop(context);
          },
        ), // TextButton

        TextButton(
          child: const Text("Yes"),
          onPressed: () {
            setState(() {
              lstStudents.remove(student);
            });

            Navigator.pop(context);
          },
        ), // TextButton

      ],
    ); // AlertDialog

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        centerTitle: true,
      ),

      body: lstStudents.isEmpty
          ? const Center(
              child: Text('No Data'),
            )

          : ListView.separated(
              itemCount: lstStudents.length,

              separatorBuilder: (context, index) =>
                  const Divider(),

              itemBuilder: (context, index) {

                Student student = lstStudents[index];

                return ListTile(
                  leading: const Icon(
                    Icons.person_outline,
                  ),

                  title: Text(
                    '${student.fname} ${student.lname}',
                  ),

                  subtitle: Text(student.city),

                  trailing: IconButton(
                    onPressed: () {
                      _showAlertDialog(context, student);
                    },

                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
