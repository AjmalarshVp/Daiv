import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home_screen/presentation/widgets/create_temple.dart';
import '../bloc/community_bloc.dart';
import '../../../book_screen/data/book_category_model.dart';
import 'package:daiv/module/community_screen/presentation/widget/explore_list_widget.dart';

import 'explore_list_widget.dart';

class Community {
  final String title;
  final String description;
  final String imageUrl;
  final String date;
  final int notificationCount;
  final String id;


  Community( {
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.date,
    required this.notificationCount,
    required this.id,
  });
}


class ExploreChannelsListwidget extends StatefulWidget {
  final VoidCallback? onJoinTap;
  final  List<Content> data;


  const ExploreChannelsListwidget({
    super.key,
    this.onJoinTap,  required this.data,
  });



  @override
  _ExploreChannelsListwidgetState createState() =>
      _ExploreChannelsListwidgetState();
}

late final int? id;
// List<Community> exploreCommList = [
//   Community(
//     title: 'Sri Ayyapa Swamy',
//     description: 'Good morning devotees',
//     imageUrl:
//     'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
//     date: '07/10/24',
//     notificationCount: 2,
//   ),
//
//
//
// ];

final List<Community> communityChannels = [

];

class _ExploreChannelsListwidgetState extends State<ExploreChannelsListwidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // Explicitly set background color to white
      child: ListView.builder(
        itemCount: widget.data.length, // List length should be dynamic
        itemBuilder: (context, index) {
          // Create the community list item
          final community = widget.data[index];
          return ListTile(
            leading: const CircleAvatar(
              backgroundImage: NetworkImage(
                'https://via.placeholder.com/150',
              ),
            ),
            title: Text(
              'Temple of serenity',// Replace with dynamic data
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            subtitle: Text(
              '1200 followers', // Replace with dynamic data
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
            trailing: Container(
              width: 60,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.transparent.withOpacity(0.3),
                    spreadRadius: 4,
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: UnicornOutlineButton(
                strokeWidth: 2,
                radius: 10,
                gradient: const LinearGradient(
                  colors: [Color(0xffF2CF66), Color(0xffFFEAAE), Color(0xffCD9738)],
                ),
                onPressed: () {
                  if (widget.onJoinTap != null) {
                    widget.onJoinTap!(); // Trigger the callback when the button is pressed
                  }

                  // context.read<CommunityBloc>().add(
                  //   // JoinCommunityEvent(
                  //   //   community.id.toString(), // Using dynamic ID
                  //   // ),
                  // );

                  // Fetch updated community data after joining
                  context.read<CommunityBloc>().add(GetCommunityEvent());

                  // Optionally, show a snack bar or some confirmation
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(content: Text('Joined ${community.title}')),
                  // );
                },
                child: const Text('Join', style: TextStyle(fontSize: 15)),
              ),
            ),
          );
        },
      ),
    );
  }
}
