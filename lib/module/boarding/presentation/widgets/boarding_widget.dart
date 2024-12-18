import 'package:daiv/common_import.dart';

class BoardingWidget extends StatefulWidget {
  final String image;
  final String txt;

  const BoardingWidget({super.key, required this.image, required this.txt});

  @override
  State<BoardingWidget> createState() => _BoardingWidgetState();
}

class _BoardingWidgetState extends State<BoardingWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          image: DecorationImage(
              image: NetworkImage(
                widget.image,
              ),
              fit: BoxFit.cover)),
    );
  }
}
final List<Map<String, String>> onboardingData = [
  {
    "image": "https://images.pexels.com/photos/29298929/pexels-photo-29298929.jpeg?auto=compress&cs=tinysrgb&h=650&w=940", // Add your images here
    "title": "Receive spiritual bliss, simple rituals, and prasadam.",
  },
  {
    "image": "https://images.pexels.com/photos/29298929/pexels-photo-29298929.jpeg?auto=compress&cs=tinysrgb&h=650&w=940",
    "title": "Puja items and priests, ready to serve your divine needs.",
  },
  {
    "image": "https://images.pexels.com/photos/29298929/pexels-photo-29298929.jpeg?auto=compress&cs=tinysrgb&h=650&w=940",
    "title": "Create your temple and seek blessings from your deity.",
  },
  {
    "image": "https://images.pexels.com/photos/29298929/pexels-photo-29298929.jpeg?auto=compress&cs=tinysrgb&h=650&w=940",
    "title": "Learn through games and get a chance to win rewards.",
  },
];