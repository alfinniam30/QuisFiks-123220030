import 'package:flutter/material.dart';
import '../models/post.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late List<Post> posts;

  Map<int, int> voteStatus = {};

  @override
  void initState() {
    super.initState();
    posts = dummyPosts.map((post) {
      return Post(
        id: post.id,
        username: post.username,
        title: post.title,
        content: post.content,
        imageUrl: post.imageUrl,
        upvotes: post.upvotes,
        downvotes: post.downvotes,
        comments: List<String>.from(post.comments),
      );
    }).toList();

    for (var post in posts) {
      voteStatus[post.id] = 0;
    }
  }

  void handleUpvote(int index) {
    setState(() {
      final post = posts[index];
      final status = voteStatus[post.id] ?? 0;

      // User hanya bisa menekan salah satu antara upvote dan downvote.
      // Contoh, ketika upvote sudah ditekan (berwarna oranye) lalu user menekan
      // downvote, maka upvote otomatis jadi tidak berwarna, dan downvote menjadi
      // warna biru.
      if (status == 0) {
        posts[index] = Post(
          id: post.id,
          username: post.username,
          title: post.title,
          content: post.content,
          imageUrl: post.imageUrl,
          upvotes: post.upvotes + 1,
          downvotes: post.downvotes,
          comments: post.comments,
        );
        voteStatus[post.id] = 1;
      } else if (status == 1) {
        posts[index] = Post(
          id: post.id,
          username: post.username,
          title: post.title,
          content: post.content,
          imageUrl: post.imageUrl,
          upvotes: post.upvotes - 1,
          downvotes: post.downvotes,
          comments: post.comments,
        );
        voteStatus[post.id] = 0;
      } else if (status == -1) {
        posts[index] = Post(
          id: post.id,
          username: post.username,
          title: post.title,
          content: post.content,
          imageUrl: post.imageUrl,
          upvotes: post.upvotes + 1,
          downvotes: post.downvotes - 1,
          comments: post.comments,
        );
        voteStatus[post.id] = 1;
      }
    });
  }

  void handleDownvote(int index) {
    setState(() {
      final post = posts[index];
      final status = voteStatus[post.id] ?? 0;

      if (status == 0) {
        posts[index] = Post(
          id: post.id,
          username: post.username,
          title: post.title,
          content: post.content,
          imageUrl: post.imageUrl,
          upvotes: post.upvotes,
          downvotes: post.downvotes + 1,
          comments: post.comments,
        );
        voteStatus[post.id] = -1;
      } else if (status == -1) {
        posts[index] = Post(
          id: post.id,
          username: post.username,
          title: post.title,
          content: post.content,
          imageUrl: post.imageUrl,
          upvotes: post.upvotes,
          downvotes: post.downvotes - 1,
          comments: post.comments,
        );
        voteStatus[post.id] = 0;
      } else if (status == 1) {

        posts[index] = Post(
          id: post.id,
          username: post.username,
          title: post.title,
          content: post.content,
          imageUrl: post.imageUrl,
          upvotes: post.upvotes - 1,
          downvotes: post.downvotes + 1,
          comments: post.comments,
        );
        voteStatus[post.id] = -1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Tampilkan [username] user yang login
        title: Text("Halo, ${widget.username}!"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          final status = voteStatus[post.id] ?? 0;
          //Buat halaman daftar postingan
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    //Nama
                    post.username,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  //Gambar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      post.imageUrl,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 10),
                  //Judul
                  Text(
                    post.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  //Deskripsi
                  Text(post.content),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => handleUpvote(index),
                        icon: Icon(
                          //1. Jika upvote ditekan warna ikon akan berubah menjadi oranye
                          Icons.arrow_upward,
                          color: status == 1 ? Colors.orange : Colors.grey,
                        ),
                      ),
                      
                      Text("${post.upvotes}"),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () => handleDownvote(index),
                        icon: Icon(
                          //jika downvote ditekan warna ikon berubah menjadi biru.

                          Icons.arrow_downward,
                          color: status == -1 ? Colors.blue : Colors.grey,
                        ),
                      ),

                      Text("${post.downvotes}"),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              //jika diklik akan membuka Detail Page
                              builder: (context) => DetailPage(post: post),
                            ),
                          );
                        },
                        //ikon komentar
                        icon: const Icon(Icons.comment),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}