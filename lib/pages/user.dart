// import 'dart:convert';
import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:instagram/pages/videos_page.dart';
import 'package:instagram/widgets/buttons_card.dart';
import 'package:instagram/widgets/category_info.dart';
import 'package:instagram/widgets/custom_text.dart';
import 'package:instagram/widgets/user_info.dart';
import 'package:http/http.dart' as http;

class User extends StatefulWidget {
  final Map info;
  const User({super.key, required this.info});

  @override
  State<User> createState() => _UserState();
}

class _UserState extends State<User> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List follower = [];
  List posts = [];
  List reels = [];

  List img = [
    "https://picsum.photos/200/300",
    "https://picsum.photos/200/300",
    "https://picsum.photos/200/300",
  ];

  //get followers
  Future<void> getfollower() async {
    String userName = widget.info['username'];
    final uri =
        "https://social-api4.p.rapidapi.com/v1/followers?username_or_id_or_url=$userName";
    final url = Uri.parse(uri);
    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': '6210b8867amsh5e79395f8e627ddp13475fjsn69b250bb58e9',
        'x-rapidapi-host': 'social-api4.p.rapidapi.com',
      },
    );
    final json = jsonDecode(response.body) as Map;
    final result = json['data']['items'] as List;
    setState(() {
      follower = result;
    });
  }

  //get reels
  Future<void> getreels() async {
    String userName = widget.info['username'];
    final uri =
        "https://social-api4.p.rapidapi.com/v1/reels?username_or_id_or_url=$userName";
    final url = Uri.parse(uri);
    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': '6210b8867amsh5e79395f8e627ddp13475fjsn69b250bb58e9',
        'x-rapidapi-host': 'social-api4.p.rapidapi.com',
      },
    );
    final json = jsonDecode(response.body) as Map;
    final result = json['data']['items'] as List;
    setState(() {
      reels = result;
    });
  }

  //get posts
  Future<void> getposts() async {
    String userName = widget.info['username'];
    final uri =
        "https://social-api4.p.rapidapi.com/v1/posts?username_or_id_or_url=$userName";
    final url = Uri.parse(uri);
    final respones = await http.get(
      url,
      headers: {
        'x-rapidapi-key': '6210b8867amsh5e79395f8e627ddp13475fjsn69b250bb58e9',
        'x-rapidapi-host': 'social-api4.p.rapidapi.com',
      },
    );
    final json = jsonDecode(respones.body) as Map;
    final result = json['data']['items'] as List;

    setState(() {
      posts = result;
    });
  }

  //initstate
  @override
  void initState() {
    getfollower();
    getposts();
    getreels();
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  //build ui
  @override
  Widget build(BuildContext context) {
    final info = widget.info;
    // final category = info['category'];
    final category = info['account_category'];
    final username = info['username'];
    final photo = info['profile_pic_url_hd'];

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 20,
        title: CustomText(txt: "${username}", fontweighte: FontWeight.bold),
        actions: [
          Icon(Icons.notifications),
          Gap(10),
          Icon(Icons.more_horiz),
          Gap(10),
        ],
      ),

      body: Column(
        children: [
          //user details
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              children: [
                Gap(13),
                //user info
                UserInfo(userImage: photo, followerNumber: follower.length),
                Gap(8),
                //category info
                CategoryInfo(
                  category: category,
                  img: [
                    follower[8]['profile_pic_url'] ??
                        "https://picsum.photos/200/300",
                    follower[45]['profile_pic_url'] ??
                        "https://picsum.photos/200/300",
                    follower[5]['profile_pic_url'] ??
                        "https://picsum.photos/200/300",
                  ],
                ),
                Gap(13),

                //button section
                ButtonsCard(),
              ],
            ),
          ),
          Gap(20),

          TabBar(
            controller: _tabController,
            unselectedLabelColor: Colors.grey,
            dividerColor: Colors.black,
            labelColor: Colors.white,
            labelPadding: EdgeInsets.all(10),
            padding: EdgeInsets.all(3),
            indicatorWeight: 1.0,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: Colors.white,
            dragStartBehavior: DragStartBehavior.down,
            tabs: [
              Icon(Icons.grid_on),
              Icon(Icons.video_library_outlined),
              Icon(Icons.person_add_alt),
            ],
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                //posts
                GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 1,
                    crossAxisSpacing: 1,
                    childAspectRatio: .55,
                  ),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return Image.network(
                      post['thumbnail_url'] ??
                          post['display_url'] ??
                          'https://via.placeholder.com/150',
                      fit: BoxFit.cover,
                    );
                  },
                ),
                //reels
                GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 1,
                    crossAxisSpacing: 1,
                    childAspectRatio: .9 / 1.6,
                  ),
                  itemCount: reels.length,
                  itemBuilder: (context, index) {
                    final reel = reels[index];
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => VideosPage(
                            videoLink: reel['video_url'],
                            // userImg: userPic,
                            // userName: username,
                          ),
                        ),
                      ),
                      child: Image.network(
                        reel['thumbnail_url'] ??
                            reel['display_url'] ??
                            'https://via.placeholder.com/150',
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
                //mentions
                Icon(Icons.person_add_alt),
              ],
            ),
          ),
        ], //1.1 / 2,
      ),
    );
  }
}
