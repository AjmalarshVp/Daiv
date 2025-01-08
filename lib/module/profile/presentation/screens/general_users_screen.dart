import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/data/model/general_users_model.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GeneralUsersScreen extends StatefulWidget {
  const GeneralUsersScreen({super.key});

  @override
  State<GeneralUsersScreen> createState() => _GeneralUsersScreenState();
}

class _GeneralUsersScreenState extends State<GeneralUsersScreen> {
  List<Content> usersList = [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (context) => ProfileBloc(profileRepository: ProfileRepository())
        ..add(
          GetAllGeneralUsersEvent(),
        ),
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is AllGeneralUsersFetchedState) {
            usersList.addAll(state.generalUsers.content);
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            appBar: CustomAppBar(
              title: 'General Users',
              leading: true,
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Container(
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 0,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: TextField(
                        // controller: _searchController,
                        style: theme
                            .extension<TextStyleThemeExtension>()!
                            .regular19!
                            .copyWith(
                              color: const Color(0xff67687C),
                            ),
                        textAlignVertical: TextAlignVertical.top,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          hintText: 'Search',
                          hintStyle: theme
                              .extension<TextStyleThemeExtension>()!
                              .regular18!
                              .copyWith(
                                color: const Color(0xff67687C),
                              ),
                          prefixIcon: CustomSvgIcons(
                            icon: SvgIcons.searchIcon,
                            height: 20.h,
                          ),
                        ),
                      ),
                    ),
                    20.hGap,
                    Expanded(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: usersList.length,
                        separatorBuilder: (context, idx) => 25.hGap,
                        itemBuilder: (ctx, idx) {
                          final user = usersList[idx];
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(100),
                                    child: Image.network(
                                      user.profilePicturePath ?? '',
                                      width: 40,
                                      height: 40,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      },
                                    ),
                                  ),
                                  20.wGap,
                                  Text(
                                    user.fullName ?? 'Unavailable',
                                    style: style.bold14,
                                  ),
                                ],
                              ),
                              if (user.following ?? false)
                                Container(
                                  padding: EdgeInsets.zero,
                                  width: 85,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: theme.disabledColor,
                                        spreadRadius: 3,
                                        blurRadius: 3,
                                      ),
                                      BoxShadow(
                                        color: theme.disabledColor,
                                        spreadRadius: 3,
                                        blurRadius: 3,
                                      ),
                                    ],
                                  ),
                                  child: Text('Remove'),
                                )
                              else
                                const GradientBorderContainer(
                                  padding: EdgeInsets.zero,
                                  width: 85,
                                  height: 35,
                                  borderRadius: 8,
                                  gradientColors: [
                                    Color(0xFFFFEAAE),
                                    Color(0xFFCD9738),
                                  ],
                                  child: Text('Follow'),
                                )
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
