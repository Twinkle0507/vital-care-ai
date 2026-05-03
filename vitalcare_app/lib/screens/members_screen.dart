import 'package:flutter/material.dart';
import '../services/api_service.dart';

class MembersScreen extends StatefulWidget {
  @override
  _MembersScreenState createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {

  List<Map<String, dynamic>> members = [];

  @override
  void initState() {
    super.initState();
    loadMembers();   // 🔥 AUTO LOAD
  }

  //////////////////////////////////////////////////////
  // 🔥 LOAD FROM DATABASE
  //////////////////////////////////////////////////////
  void loadMembers() async {
    var data = await ApiService.getMembers();

    setState(() {
      members = data.map<Map<String, dynamic>>((e) => {
        "name": e["name"],
        "phone": e["phone"],
        "temp": e["temp_limit"],
        "hr": e["hr_limit"],
        "call": e["call"],
        "sms": e["sms"],
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF6F7FB),

      child: Column(
        children: [

          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text("Members",
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),

                GestureDetector(
                  onTap: showAddDialog,
                  child: CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Icon(Icons.person_add, color: Colors.white),
                  ),
                )
              ],
            ),
          ),

          Expanded(
            child: members.isEmpty
                ? Center(child: Text("No members added"))
                : ListView(
                    children: members.asMap().entries.map((entry) {
                      return memberCard(entry.value, entry.key);
                    }).toList(),
                  ),
          )
        ],
      ),
    );
  }

  //////////////////////////////////////////////////////
  // ➕ ADD MEMBER
  //////////////////////////////////////////////////////
  void showAddDialog() {

    TextEditingController name = TextEditingController();
    TextEditingController phone = TextEditingController();
    TextEditingController temp = TextEditingController();
    TextEditingController hr = TextEditingController();

    bool call = true;
    bool sms = false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: Text("Add Member"),

              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  TextField(controller: name, decoration: InputDecoration(labelText: "Name")),
                  TextField(controller: phone, decoration: InputDecoration(labelText: "Phone")),
                  TextField(controller: temp, decoration: InputDecoration(labelText: "Temp")),
                  TextField(controller: hr, decoration: InputDecoration(labelText: "HR")),

                  SwitchListTile(
                    title: Text("Call Alert"),
                    value: call,
                    onChanged: (v) => setStateDialog(() => call = v),
                  ),

                  SwitchListTile(
                    title: Text("SMS Alert"),
                    value: sms,
                    onChanged: (v) => setStateDialog(() => sms = v),
                  ),
                ],
              ),

              actions: [

                TextButton(
                  child: Text("Cancel"),
                  onPressed: () => Navigator.pop(context),
                ),

                ElevatedButton(
                  child: Text("Save"),
                  onPressed: () async {

                    bool success = await ApiService.addMember(
                      name: name.text,
                      phone: phone.text,
                      tempLimit: int.tryParse(temp.text) ?? 0,
                      hrLimit: int.tryParse(hr.text) ?? 0,
                      call: call,
                      sms: sms,
                    );

                    if (success) {
                      loadMembers();   // 🔥 refresh from DB
                      Navigator.pop(context);
                    }
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  //////////////////////////////////////////////////////
  // 👤 CARD
  //////////////////////////////////////////////////////
  Widget memberCard(Map member, int index) {
    return ListTile(
      title: Text(member["name"]),
      subtitle: Text(member["phone"]),
    );
  }
}