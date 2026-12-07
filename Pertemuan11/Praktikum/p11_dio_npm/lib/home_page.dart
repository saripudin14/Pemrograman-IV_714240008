import 'package:flutter/material.dart';
import 'data_service.dart';
import 'user.dart';
import 'user_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DataService _dataService = DataService();
  final _formKey = GlobalKey<FormState>();
  final _nameCtl = TextEditingController();
  final _jobCtl = TextEditingController();
  String _result = '-';
  List<User> _users = [];
  UserCreate? usCreate; // data hasil POST
  UserUpdate? usUpdate; // CHALLENGE: data hasil PUT

  @override
  void dispose() {
    _nameCtl.dispose();
    _jobCtl.dispose();
    super.dispose();
  }

  void displaySnackbar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('REST API (DIO)')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildField(_nameCtl, 'Name'),
                const SizedBox(height: 8.0),
                _buildField(_jobCtl, 'Job'),
                const SizedBox(height: 8.0),
                Row(
                  children: [
                    // ---------------- GET ----------------
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final res = await _dataService.getUsers();
                          if (res != null) {
                            setState(() {
                              _users = [];
                              _result = res.toString();
                            });
                          } else {
                            displaySnackbar('Failed to get data');
                          }
                        },
                        child: const Text('GET'),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    // ---------------- POST ----------------
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_nameCtl.text.isEmpty || _jobCtl.text.isEmpty) {
                            displaySnackbar('Semua field harus diisi');
                            return;
                          }
                          final postModel = UserCreate(
                            name: _nameCtl.text,
                            job: _jobCtl.text,
                          );
                          UserCreate? res =
                              await _dataService.postUser(postModel);
                          if (!mounted) return;
                          if (res == null) {
                            displaySnackbar('Failed to post data');
                            return;
                          }
                          setState(() {
                            _users = [];
                            _result = res.toString();
                            usCreate = res;
                          });
                          _nameCtl.clear();
                          _jobCtl.clear();
                        },
                        child: const Text('POST'),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    // ---------------- PUT (CHALLENGE) ----------------
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_nameCtl.text.isEmpty || _jobCtl.text.isEmpty) {
                            displaySnackbar('Semua field harus diisi');
                            return;
                          }
                          final putModel = UserUpdate(
                            name: _nameCtl.text,
                            job: _jobCtl.text,
                          );
                          final res =
                              await _dataService.putUser('3', putModel);
                          if (!mounted) return;
                          if (res == null) {
                            displaySnackbar('Failed to update data');
                            return;
                          }
                          setState(() {
                            _users = [];
                            _result = res.toString();
                            usUpdate = res;
                          });
                          _nameCtl.clear();
                          _jobCtl.clear();
                        },
                        child: const Text('PUT'),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    // ---------------- DELETE ----------------
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final res = await _dataService.deleteUser('4');
                          if (!mounted) return;
                          if (res == null) {
                            displaySnackbar('Failed to delete data');
                            return;
                          }
                          setState(() {
                            _users = [];
                            _result = res.toString();
                          });
                        },
                        child: const Text('DELETE'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Row(
                  children: [
                    // ---------------- GET (Model Class) ----------------
                    Expanded(
                      flex: 4,
                      child: ElevatedButton(
                        onPressed: () async {
                          final users = await _dataService.getUserModel();
                          if (users == null) {
                            displaySnackbar('Failed to get data');
                            return;
                          }
                          setState(() {
                            _users = users.toList();
                          });
                        },
                        child: const Text('Model Class User Example'),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    // ---------------- RESET (CHALLENGE) ----------------
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _result = '-';
                            _users.clear();
                            usCreate = null; // hapus card POST
                            usUpdate = null; // hapus card PUT
                          });
                        },
                        child: const Text('Reset'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                const Text(
                  'Result',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8.0),
                Expanded(
                  child: _users.isEmpty
                      ? SingleChildScrollView(child: Text(_result))
                      : _buildListUser(),
                ),
                const SizedBox(height: 8.0),
                hasilCard(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController ctl, String label) {
    return TextFormField(
      controller: ctl,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: ctl.clear,
        ),
      ),
    );
  }

  Widget _buildListUser() {
    return ListView.separated(
      itemBuilder: (context, index) {
        final user = _users[index];
        return Card(
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(20.0),
              child: Image.network(user.avatar),
            ),
            title: Text('${user.firstName} ${user.lastName}'),
            subtitle: Text(user.email),
          ),
        );
      },
      separatorBuilder: (context, index) => const SizedBox(height: 10.0),
      itemCount: _users.length,
    );
  }

  // CHALLENGE: menampilkan card POST (biru) dan/atau card PUT (oranye)
  Widget hasilCard(BuildContext context) {
    return Column(
      children: [
        if (usCreate != null) UserCard(usrCreate: usCreate!),
        if (usCreate != null && usUpdate != null) const SizedBox(height: 8.0),
        if (usUpdate != null) UserUpdateCard(usrUpdate: usUpdate!),
        if (usCreate == null && usUpdate == null) const Text('no data'),
      ],
    );
  }
}