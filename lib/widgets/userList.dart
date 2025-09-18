// import 'package:flutter/material.dart';

// class UserListPage extends StatefulWidget {
//   const UserListPage({super.key});

//   @override
//   State<UserListPage> createState() => _UserListPageState();
// }

// class _UserListPageState extends State<UserListPage>
//     with SingleTickerProviderStateMixin {
//   final List<Map<String, String>> users = [
//     {
//       "name": "John Doe",
//       "location": "New York, USA",
//       "company": "ABC Corp",
//       "image": "https://randomuser.me/api/portraits/men/1.jpg"
//     },
//     {
//       "name": "Alice Smith",
//       "location": "London, UK",
//       "company": "XYZ Ltd",
//       "image": "https://randomuser.me/api/portraits/women/2.jpg"
//     },
//   ];

//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController companyController = TextEditingController();

//   final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

//   void _showAddUserDialog() {
//     showGeneralDialog(
//       context: context,
//       barrierDismissible: true,
//       barrierLabel: "Add User",
//       pageBuilder: (context, animation, secondaryAnimation) => const SizedBox(),
//       transitionBuilder: (context, animation, secondaryAnimation, child) {
//         return ScaleTransition(
//           scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
//           child: FadeTransition(
//             opacity: animation,
//             child: AlertDialog(
//               title: const Text("Add New User"),
//               content: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     TextFormField(
//                       controller: nameController,
//                       decoration: const InputDecoration(labelText: "Name"),
//                       validator: (value) =>
//                           value == null || value.isEmpty ? "Enter name" : null,
//                     ),
//                     TextFormField(
//                       controller: locationController,
//                       decoration: const InputDecoration(labelText: "Location"),
//                       validator: (value) => value == null || value.isEmpty
//                           ? "Enter location"
//                           : null,
//                     ),
//                     TextFormField(
//                       controller: companyController,
//                       decoration: const InputDecoration(labelText: "Company"),
//                       validator: (value) => value == null || value.isEmpty
//                           ? "Enter company"
//                           : null,
//                     ),
//                   ],
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pop(context); // close dialog
//                   },
//                   child: const Text("Cancel"),
//                 ),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       final newUser = {
//                         "name": nameController.text,
//                         "location": locationController.text,
//                         "company": companyController.text,
//                         "image":
//                             "https://randomuser.me/api/portraits/lego/1.jpg",
//                       };
//                       users.insert(0, newUser);
//                       _listKey.currentState!.insertItem(0,
//                           duration: const Duration(milliseconds: 500));
//                       nameController.clear();
//                       locationController.clear();
//                       companyController.clear();
//                       Navigator.pop(context);
//                     }
//                   },
//                   child: const Text("Add"),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//       transitionDuration: const Duration(milliseconds: 400),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Users"),
//         backgroundColor: Colors.green,
//       ),
//       body: AnimatedList(
//         key: _listKey,
//         initialItemCount: users.length,
//         itemBuilder: (context, index, animation) {
//           final user = users[index];
//           return SizeTransition(
//             sizeFactor:
//                 CurvedAnimation(parent: animation, curve: Curves.easeOut),
//             child: Card(
//               margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               elevation: 3,
//               child: ListTile(
//                 leading: CircleAvatar(
//                   radius: 28,
//                   backgroundImage: NetworkImage(user["image"]!),
//                 ),
//                 title: Text(
//                   user["name"]!,
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         const Icon(Icons.location_on,
//                             size: 16, color: Colors.grey),
//                         const SizedBox(width: 4),
//                         Expanded(
//                           child: Text(
//                             user["location"]!,
//                             style: const TextStyle(color: Colors.grey),
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     ),
//                     Text(
//                       user["company"]!,
//                       style: const TextStyle(color: Colors.grey, fontSize: 12),
//                     ),
//                   ],
//                 ),
//                 trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//               ),
//             ),
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _showAddUserDialog,
//         backgroundColor: Colors.green,
//         child: const Icon(Icons.add),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }


import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage>
    with SingleTickerProviderStateMixin {
  final List<Map<String, String>> users = [
    {
      "name": "John Doe",
      "location": "New York, USA",
      "company": "ABC Corp",
      "image": "https://randomuser.me/api/portraits/men/1.jpg"
    },
    {
      "name": "Alice Smith",
      "location": "London, UK",
      "company": "XYZ Ltd",
      "image": "https://randomuser.me/api/portraits/women/2.jpg"
    },
  ];

  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController companyController = TextEditingController();

  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  bool _isLoading = false;

  // Generate a random avatar image URL
  String _getRandomAvatarImage() {
    final avatarTypes = ['men', 'women', 'lego'];
    final randomType = avatarTypes[DateTime.now().millisecond % avatarTypes.length];
    final randomId = DateTime.now().millisecond % 99 + 1;
    return "https://randomuser.me/api/portraits/$randomType/$randomId.jpg";
  }

  // Add user to both local list and Firebase
  Future<void> _addUserToFirebase() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Create new user for Firebase
      final newUser = UserModel(
        name: nameController.text.trim(),
        location: locationController.text.trim(),
        company: companyController.text.trim(),
        image: _getRandomAvatarImage(),
        createdAt: DateTime.now(),
      );

      // Add to Firebase
      await UserService.addUser(newUser);

      // Add to local list for UI
      final newUserMap = {
        "name": nameController.text,
        "location": locationController.text,
        "company": companyController.text,
        "image": _getRandomAvatarImage(),
      };

      users.insert(0, newUserMap);
      _listKey.currentState!.insertItem(0,
          duration: const Duration(milliseconds: 500));

      nameController.clear();
      locationController.clear();
      companyController.clear();

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('User added successfully to Firebase!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        print('Error adding user: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error adding user: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Show Firebase users in a dialog
  void _showFirebaseUsersDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Firebase Users',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(),
              Expanded(
                child: StreamBuilder<List<UserModel>>(
                  stream: UserService.getUsersStream(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          'Error: ${snapshot.error}',
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }

                    final firebaseUsers = snapshot.data ?? [];

                    if (firebaseUsers.isEmpty) {
                      return const Center(
                        child: Text(
                          'No users in Firebase yet.\nAdd some users to see them here!',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: firebaseUsers.length,
                      itemBuilder: (context, index) {
                        final user = firebaseUsers[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(user.image),
                              onBackgroundImageError: (_, __) {},
                              child: user.image.isEmpty 
                                ? Text(user.name.isNotEmpty ? user.name[0].toUpperCase() : '?')
                                : null,
                            ),
                            title: Text(user.name),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('📍 ${user.location}'),
                                Text('🏢 ${user.company}'),
                                Text('📅 ${user.createdAt.toString().substring(0, 16)}'),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                bool? confirm = await showDialog<bool>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text('Delete User'),
                                    content: Text('Delete ${user.name} from Firebase?'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context, false),
                                        child: const Text('Cancel'),
                                      ),
                                      ElevatedButton(
                                        onPressed: () => Navigator.pop(context, true),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                        ),
                                        child: const Text('Delete'),
                                      ),
                                    ],
                                  ),
                                );

                                if (confirm == true && user.id != null) {
                                  try {
                                    await UserService.deleteUser(user.id!);
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('User deleted from Firebase!'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Error: $e'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  }
                                }
                              },
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddUserDialog() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Add User",
      pageBuilder: (context, animation, secondaryAnimation) => const SizedBox(),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          child: FadeTransition(
            opacity: animation,
            child: AlertDialog(
              title: const Text("Add New User"),
              content: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: "Name"),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter name" : null,
                    ),
                    TextFormField(
                      controller: locationController,
                      decoration: const InputDecoration(labelText: "Location"),
                      validator: (value) => value == null || value.isEmpty
                          ? "Enter location"
                          : null,
                    ),
                    TextFormField(
                      controller: companyController,
                      decoration: const InputDecoration(labelText: "Company"),
                      validator: (value) => value == null || value.isEmpty
                          ? "Enter company"
                          : null,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: _isLoading ? null : () {
                    Navigator.pop(context); // close dialog
                  },
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : _addUserToFirebase,
                  child: _isLoading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text("Add"),
                ),
              ],
            ),
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Users"),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.cloud),
            tooltip: 'View Firebase Users',
            onPressed: () {
              _showFirebaseUsersDialog();
            },
          ),
        ],
      ),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: users.length,
        itemBuilder: (context, index, animation) {
          final user = users[index];
          return SizeTransition(
            sizeFactor:
                CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: ListTile(
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(user["image"]!),
                ),
                title: Text(
                  user["name"]!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            user["location"]!,
                            style: const TextStyle(color: Colors.grey),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      user["company"]!,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddUserDialog,
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
