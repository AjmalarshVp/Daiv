import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/review/data/model/review_model.dart';
import 'package:daiv/module/store/review/domain/repositories/review_api_impl.dart';
import 'package:daiv/module/store/review/presentation/bloc/review_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'arguments/review_screen_args.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({required this.args, super.key});
  final ReviewScreenArgs args;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return CustomScaffold(
      appBar: CustomAppBar(title: "Reviews"),
      body: BlocProvider(
        create: (BuildContext context) => ReviewBloc(reviewApi: ReviewApiImpl())
          ..add(GetReviews(productId: args.productId, productType: '')),
        child: BlocBuilder<ReviewBloc, ReviewState>(builder: (context, state) {
          if (state is Reviews) {
            List<ReviewAndFeedback> reviewAndFeedbacks =
                state.data.reviewAndFeedbacks;
            return SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h),
                  child: Column(
                      children:
                          List.generate(reviewAndFeedbacks.length, (index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 50.h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  if (reviewAndFeedbacks[index].profilePicUrl !=
                                      null) ...[
                                    ClipOval(
                                      child: Image.network(
                                        reviewAndFeedbacks[index]
                                            .profilePicUrl!,
                                        width: 40,
                                        height: 40,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ] else ...[
                                    Container(
                                      height: 30.h,
                                      width: 30.w,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: AssetImage(AssetsPath.plainBg),
                                        ),
                                      ),
                                    ),
                                  ],
                                  10.wGap,
                                  TextWidget(
                                    textContent: reviewAndFeedbacks[index].name,
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .bold14!,
                                    overFlow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Row(
                                    children: List.generate(5, (ratingIndex) {
                                      return Padding(
                                        padding:
                                            const EdgeInsets.only(left: 5.0),
                                        child: CustomSvgIcons(
                                          icon: (reviewAndFeedbacks[index]
                                                      .rating >
                                                  ratingIndex)
                                              ? SvgIcons.starIcon
                                              : SvgIcons.starIcon,
                                        ),
                                      );
                                    }),
                                  ),
                                  2.hGap,
                                  TextWidget(
                                    textContent:
                                        '${reviewAndFeedbacks[index].rating}',
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .semiBold12!,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        5.hGap,
                        TextWidget(
                          textContent: reviewAndFeedbacks[index].comments,
                          tStyle: themeData
                              .extension<TextStyleThemeExtension>()!
                              .regular14lightGrey!,
                        ),
                        20.hGap,
                      ],
                    );
                  })),
                ),
              ),
            );
          }
          return const SizedBox();
        }),
      ),
    );
  }
}
