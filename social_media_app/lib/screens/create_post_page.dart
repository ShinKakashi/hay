import 'package:flutter/material.dart';
import '../data/mock_data.dart';

// ⭐ MARK'S NOTE: ETO YUNG SCREEN KUNG SAAN GUMAGAWA NG BAGONG POST.
// 💡 IMPORTANT: DITO NANGYAYARI YUNG "INPUT" NG DATA GALING SA USER.
class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  // ⭐ MARK'S NOTE: TEXT-EDITING-CONTROLLER yung gamit ko para "makuha" yung text 
  // na tinatype sa screen para ma-save natin sa listahan.
  final TextEditingController _contentController = TextEditingController();

  // 🚀 MARK'S NOTE [IMPORTANT]: ETO YUNG FUNCTION NA NAG-SA-SAVE NG POST.
  void _submitPost() {
    // Check muna kung may laman yung text field para hindi empty post.
    if (_contentController.text.trim().isEmpty) return;

    // ⭐ MARK'S NOTE: GUMAGAWA AKO NG 'MAP' OBJECT PARA SA BAGONG POST. 
    final newPost = {
      "type": "text",
      "username": currentUserData["name"], // 👈 ETO YUNG PANGALAN MO NA LILITAW SA POST.
      "avatarUrl": myAvatarUrl,
      "content": _contentController.text,
      "timestamp": "Just now",
      "replies": [],
      "likes": 0,
      "isLiked": false
    };

    // 🚀 MARK'S NOTE [DATA PASSING]: GINAGAMIT KO ANG "Navigator.pop(context, newPost)"
    // PARA IBALIK YUNG DATA SA HOME PAGE. ETO YUNG PINAKA-IMPORTANTENG LOGIC DITO.
    Navigator.pop(context, newPost);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // ⭐ MARK'S NOTE: GINAWA KONG BLACK ANG BACKGROUND PARA STAND OUT YUNG WHITE TEXT.
        backgroundColor: Colors.black,
        // ⭐ MARK'S NOTE: GINAWA KONG WHITE AT BOLD YUNG "Create Post" TITLE.
        title: const Text(
          "Create Post", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
        ),
        // ⭐ MARK'S NOTE: GINAWA KONG WHITE YUNG BACK BUTTON LOGO.
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          // ⭐ MARK'S NOTE: ETO YUNG "POST" BUTTON. GINAWA KONG WHITE PARA VISIBLE SA TABI NG TITLE.
          TextButton(
            onPressed: _submitPost,
            child: const Text(
              "Post", 
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Avatar mo.
                      CircleAvatar(backgroundImage: NetworkImage(myAvatarUrl)),
                      const SizedBox(width: 15),
                      // ⭐ MARK'S NOTE: NILAGAY KO YUNG PANGALAN MO DITO PARA VISIBLE SA SCREEN.
                      Text(
                        currentUserData["name"], 
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: TextField(
                      controller: _contentController,
                      maxLines: null,
                      autofocus: true,
                      decoration: const InputDecoration(
                        hintText: "What's on your mind?",
                        border: InputBorder.none, 
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // ⭐ MARK'S NOTE: DITO KO NILAGAY YUNG MGA ICONS PARA SA PHOTO AT VIDEO.
          const Divider(height: 1),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Row(
              children: [
                const Text("Add to your post", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                const Spacer(),
                // 📸 Photo Icon
                IconButton(
                  icon: const Icon(Icons.photo_library, color: Colors.green, size: 28),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Gallery opened (Simulation only)")));
                  },
                ),
                // 🎥 Video Icon
                IconButton(
                  icon: const Icon(Icons.videocam, color: Colors.red, size: 30),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Camera opened (Simulation only)")));
                  },
                ),
                // 📍 Location Icon
                IconButton(
                  icon: const Icon(Icons.location_on, color: Colors.orange, size: 28),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
