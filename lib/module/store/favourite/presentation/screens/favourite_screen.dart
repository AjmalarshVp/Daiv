import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api_impl.dart';
import 'package:daiv/module/store/favourite/presentation/bloc/favourite_bloc.dart';

// import 'package:daiv/module/store/favourite/presentation/widgets/favourite_grids_widget.dart';
import 'package:daiv/module/store/products/presentation/widgets/product_grids_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../products/presentation/bloc/products/products_bloc.dart';
import 'arguments/favourite_screen_args.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({required this.args, super.key});

  final FavouriteScreenArgs args;

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {

  FavouriteBloc favouriteBloc  =FavouriteBloc(favouriteApi: FavouriteApiImpl());
  @override
  void initState() {
    favouriteBloc  =FavouriteBloc(favouriteApi: FavouriteApiImpl());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
            value: BlocProvider.of<CartBloc>(widget.args.context!)),
        BlocProvider(
            create: (BuildContext context) =>
                favouriteBloc
                  ..add(GetFavourites()))
      ],
      child: CustomScaffold(
        appBar: CustomAppBar(title: "Favourites", onBackPressed: (){
          context.pop(true);
        },action: [
          CustomSvgIcons(
            onTap: () {},
            icon: SvgIcons.searchIcon,
          ),
          20.wGap,
          const CartIcon(),
          20.wGap,
        ]),
        body: Column(
          children: [
            16.hGap,
            BlocConsumer<FavouriteBloc, FavouriteState>(
                listener: (context, state) {
              if (state is FavouriteDeleted) {
                if (widget.args.context != null) {
                  BlocProvider.of<FavouriteBloc>(widget.args.context!)
                      .add(NotifyFavouriteDeleted(productId: state.productId));
                }
              }
            }, builder: (builderContext, state) {
              if (state is Favourites) {
                return Expanded(
                  child: ProductGridsWidget(
                    data: state.data,
                    isScrollable: true,
                    bloc: widget.args.bloc,
                    favList: state.data.content!
                        .map(
                          (e) => e.productId,
                        )
                        .toList(),
                    context: widget.args.context!,
                    onFavUpdated: () {
                      favouriteBloc
                        .add(GetFavourites());
                      // widget.args.bloc.add(GetProductsByCategory(
                      //   categoryId: selectedCategory.value.id,
                      //   isProduct: true,
                      // ));
                    },
                  ),
                );
              }
              return const SizedBox();
            }),
          ],
        ),
      ),
    );
  }
}
