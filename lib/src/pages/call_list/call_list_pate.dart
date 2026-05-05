import 'package:flutter/material.dart';


class ContactListScreen extends StatelessWidget {
  const ContactListScreen({super.key});

  @override
  Widget build(BuildContext context) {
  
final List<Contact> contacts =[
  const Contact(name: 'ອາຈານ ອິນໄຊ', phone: '99454543'),
  const Contact(name: 'ນັກຮຽນ ຫ້ອງ BCSP6E-PM2', phone: '0987654321'),
  const Contact(name: 'ນັກຮຽນ ຫ້ອງ BCSP6E-PM2', phone: '567890123'),
  const Contact(name: 'ນັກຮຽນ ຫ້ອງ C-CS2-PM2', phone: '0123456789'),
];
    return Scaffold(
      appBar: AppBar(
        title: const Text('ລາຍຊື່ຕິດຕໍ່'),
        backgroundColor: Colors.blueAccent,
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 15),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green.shade100,
                child: Text('${index + 1}'),
              ),
              title: Text(contacts[index].name),
              subtitle: Text(contacts[index].phone),
              trailing: IconButton(
                icon: const Icon(Icons.call, color: Colors.blueAccent),
                onPressed: () {},
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellowAccent,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

}
class Contact {
    const Contact({required this.name, required this.phone});
    final String name;
    final String phone;
  }