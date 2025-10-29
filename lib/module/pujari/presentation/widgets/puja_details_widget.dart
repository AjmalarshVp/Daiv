import 'package:daiv/module/pujari/domain/pujari_repo_impl.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share_plus/share_plus.dart';

class PujaDetailsWidget extends StatefulWidget {
  final List<String> imageUrls;
  final String categoryText;
  final String imagePath;
  final String description;
  final bool isFav;
  final int pujaId;
  final PujariBloc pujariBloc;

  const PujaDetailsWidget(
      {super.key,
      required this.imageUrls,
      required this.categoryText,
      required this.imagePath,
      required this.description,
      required this.isFav,
      required this.pujaId,
      required this.pujariBloc});

  @override
  _PujaDetailsWidgetState createState() => _PujaDetailsWidgetState();
}

class _PujaDetailsWidgetState extends State<PujaDetailsWidget> {
  int _currentIndex = 0;
  int quantity = 0;
  bool _isSharing = false;

  void decrementQuantity() {
    if (quantity > 0) {
      setState(() {
        quantity--;
      });
    }
  }

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  late PujariBloc _bloc;
  bool isFav = false;

  @override
  void initState() {
    isFav = widget.isFav;
    _bloc = PujariBloc(PujariRepoImpl());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => widget.pujariBloc,
      child: BlocListener<PujariBloc, PujariState>(
        listener: (context, state) {
          if (state is PujaFavAddedState) {
            // isFav = state.isAdded;
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 258,
              child: PageView.builder(
                itemCount: widget.imageUrls.length + 1,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Image.network(
                      widget.imagePath,
                      width: MediaQuery.of(context).size.width,
                      height: 245,
                      fit: BoxFit.fill,
                    );
                  } else {
                    return Image.network(
                      widget.imageUrls[index - 1],
                      width: MediaQuery.of(context).size.width,
                      height: 245,
                      fit: BoxFit.fill,
                    );
                  }
                },
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.imageUrls.length + 1, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  width: _currentIndex == index ? 12.0 : 8.0,
                  height: _currentIndex == index ? 8 : 7.0,
                  decoration: BoxDecoration(
                    color: _currentIndex == index
                        ? const Color(0xFF6F7380)
                        : const Color(0xFFDFE2E8),
                    shape: BoxShape.circle,
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      widget.categoryText,
                      style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontFamily: "CabinetGrotesk"),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    BlocBuilder<PujariBloc, PujariState>(
                      builder: (context, state) {
                        return GestureDetector(
                          onTap: () {
                            _bloc.add(PujaFavOnTap(pujaId: widget.pujaId));

                            setState(() {
                              isFav = !isFav;
                            });
                          },
                          child: SvgPicture.asset(
                            isFav ? SvgIcons.favFilledIcon : SvgIcons.favIcon,
                            height: 22,
                            width: 20,
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    //need update the links as per required
                    GestureDetector(
                      onTap: () async {
                        // Prevent multiple taps
                        if (_isSharing) return;

                        _isSharing = true;

                        try {
                          String shareMessage = '''
                                    🙏 ${widget.categoryText}
                                    
                                    ${widget.description}
                                    
                                    Book your puja now!
                                          '''
                              .trim();

                          // Share with image URL
                          if (widget.imagePath.isNotEmpty) {
                            await Share.shareUri(
                              Uri.parse(widget.imagePath),
                            );
                          } else {
                            await Share.share(shareMessage);
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Unable to share'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                        } finally {
                          // Reset the flag after sharing is complete
                          _isSharing = false;
                        }
                      },
                      child: SvgPicture.asset(
                        SvgIcons.shareIcon,
                        height: 20,
                        width: 22,
                      ),
                    ),
                    10.wGap,
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  widget.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF67687C),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
