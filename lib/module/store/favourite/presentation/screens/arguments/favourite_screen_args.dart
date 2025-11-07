import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:flutter/material.dart';

class FavouriteScreenArgs {
  FavouriteScreenArgs({required this.context, required this.bloc});

  final ProductsBloc bloc;
  final BuildContext? context;
}
