import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Siswa',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 255, 128, 0),
          foregroundColor: Color.fromARGB(255, 255, 255, 255),
        ),
      ),
      home: const DaftarSIswa(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DaftarSIswa extends StatefulWidget {
  const DaftarSIswa({super.key});

  @override
  State<DaftarSIswa> createState() => _DaftarSIswaState();
}

class _DaftarSIswaState extends State<DaftarSIswa> {
  // initial data dummy
  final List<String> _students = ['Budi', 'Siti'];

  final _formKey = GlobalKey<FormState>();
  
  final _nameController = TextEditingController();

  void _showAddStudentDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Siswa Baru'),
          content: Form(
            key: _formKey, 
            child: TextFormField(
              controller: _nameController,
              maxLength: 50,
              validator: ValidationBuilder(localeName:'id').required("Nama Tidak Boleh Kosong").minLength(3,"Nama Minimal 3 Karakter").build(),
              decoration: const InputDecoration(
                labelText: 'Nama Siswa',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _nameController.clear(); 
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  setState(() {
                    _students.add(_nameController.text);
                  });
                  _nameController.clear(); 
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Nama Siswa'),
      ),
      body: ListView.builder(
        itemCount: _students.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:  Colors.orangeAccent,
                child: Text((index + 1).toString()),
              ),
              title: Text(_students[index]),
            ),
          );
        },
      ),
      floatingActionButton: 
        ElevatedButton(
        onPressed: () { 
          _showAddStudentDialog();
         },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(10),
          backgroundColor: const Color.fromARGB(255, 252, 135, 18),
          foregroundColor: const Color.fromARGB(255, 255, 255, 255),
        ),
        child: const Text("Tambah Siswa baru", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}