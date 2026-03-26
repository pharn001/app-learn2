import 'package:flutter/material.dart';

// ສ້າງ StatefulWidget ເພາະແອັບນີ້ມີການປ່ຽນແປງຂໍ້ມູນ (ເພີ່ມ/ລົບ Todo)
class TodoListApp extends StatefulWidget {
  const TodoListApp({super.key});

  @override
  State<TodoListApp> createState() => _TodoListAppState();
}

class _TodoListAppState extends State<TodoListApp> {
  // ປະກາດ List ປະເພດ String ເພື່ອເກັບລາຍການ Todo ທັງໝົດ
  final List<String> _todoList = [];
  
  // ປະກາດ Controller ເພື່ອໃຊ້ຈັດການ ແລະ ດຶງຂໍ້ມູນຈາກ TextField
  final TextEditingController _controller = TextEditingController();

  // 1. ຟັງຊັນສະແດງ Dialog (Popup) ຢູ່ເຄິ່ງກາງໜ້າຈໍ
  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          // ປັບຂອບໃຫ້ມົນ 15 ພິກເຊລ
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text("ເພີ່ມລາຍການໃໝ່"),
          content: TextField(
            controller: _controller, // ເຊື່ອມຕໍ່ກັບ Controller ທີ່ປະກາດໄວ້ຂ້າງເທິງ
            autofocus: true,          // ໃຫ້ຄີບອດເດັ້ງຂຶ້ນມາທັນທີເມື່ອເປີດ Dialog
            decoration: const InputDecoration(
              hintText: "ພິມຂໍ້ຄວາມບ່ອນນີ້...",
            ),
          ),
          actions: [
            // ປຸ່ມຍົກເລີກ
            TextButton(
              onPressed: () => Navigator.pop(context), // ປິດ Dialog ໂດຍບໍ່ເຮັດຫຍັງ
              child: const Text("ຍົກເລີກ", style: TextStyle(color: Colors.grey)),
            ),
            // ປຸ່ມບັນທຶກ
            ElevatedButton(
              onPressed: () {
                _addTodo();            // ເອີ້ນໃຊ້ຟັງຊັນເພີ່ມຂໍ້ມູນ
                Navigator.pop(context); // ປິດ Dialog ຫຼັງຈາກເພີ່ມແລ້ວ
              },
              child: const Text("ບັນທຶກ"),
            ),
          ],
        );
      },
    );
  }

  // ຟັງຊັນສຳລັບເພີ່ມຂໍ້ມູນລົງໃນ List
  void _addTodo() {
    // ກວດສອບກ່ອນວ່າຊ່ອງພິມບໍ່ໄດ້ວ່າງເປົ່າ
    if (_controller.text.isNotEmpty) {
      setState(() {
        _todoList.add(_controller.text); // ເພີ່ມຂໍ້ຄວາມຈາກ TextField ລົງໃນ List
        _controller.clear();             // ລ້າງຂໍ້ຄວາມໃນ TextField ໃຫ້ວ່າງຄືເກົ່າ
      });
    }
  }

  // ຟັງຊັນສຳລັບລົບຂໍ້ມູນໂດຍໃຊ້ Index (ຕຳແໜ່ງ) ເປັນຕົວກຳນົດ
  void _deleteTodo(int index) {
    setState(() {
      _todoList.removeAt(index); // ລົບຂໍ້ມູນໃນ List ຕາມຕຳແໜ່ງທີ່ເລືອກ
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo List (ມີລຳດັບ)"),
        centerTitle: true, // ຈັດຂໍ້ຄວາມ Title ໃຫ້ຢູ່ເຄິ່ງກາງ AppBar
      ),
      // ໃຊ້ Ternary Operator ກວດສອບວ່າ List ວ່າງຫຼືບໍ່
      body: _todoList.isEmpty
          ? const Center(child: Text("ຍັງບໍ່ມີຂໍ້ມູນ, ກົດປຸ່ມ + ເພື່ອເພີ່ມ"))
          : ListView.builder(
              itemCount: _todoList.length, // ກຳນົດຈຳນວນແຖວຕາມຂໍ້ມູນທີ່ມີໃນ List
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  child: ListTile(
                    // leading: ສ່ວນສະແດງຜົນທາງໜ້າ (ໃນນີ້ໃຊ້ສະແດງລຳດັບ)
                    leading: CircleAvatar(
                      backgroundColor: Colors.blueAccent,
                      child: Text(
                        "${index + 1}", // ສະແດງເລກລຳດັບ (index ເລີ່ມຈາກ 0 ເລີຍຕ້ອງ + 1)
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    // title: ສ່ວນສະແດງເນື້ອຫາຫຼັກ (ຂໍ້ຄວາມ Todo)
                    title: Text(_todoList[index]),
                    // trailing: ສ່ວນສະແດງຜົນທາງຫຼັງ (ໃນນີ້ໃຊ້ສະແດງປຸ່ມລົບ)
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => _deleteTodo(index), // ສັ່ງລົບແຖວນັ້ນໆ
                    ),
                  ),
                );
              },
            ),
      // ປຸ່ມກົມໆທີ່ຟູຢູ່ມຸມຂວາລຸ່ມ
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog, // ເມື່ອກົດໃຫ້ເປີດ Dialog ປ້ອນຂໍ້ມູນ
        child: const Icon(Icons.add),
      ),
    );
  }
}
