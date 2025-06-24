import 'dart:io';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
import 'package:daiv/module/temple/model/local_temple.dart';
import 'package:daiv/module/temple/presentation/screens/create_temple/presentation/bloc/create_temple_bloc.dart';
import 'package:daiv/module/temple/presentation/usecase/hive_helper.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:path_provider/path_provider.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

Directory? appDir;

class ShowCaseCreateTempleScreen extends StatelessWidget {
  const ShowCaseCreateTempleScreen({super.key, required this.isShownCase});

  final bool isShownCase;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ShowCaseWidget(
        enableShowcase: isShownCase,
        builder: (context) => const CreateTempleScreen(),
      ),
    );
  }
}

class CreateTempleScreen extends StatefulWidget {
  const CreateTempleScreen({super.key});

  @override
  State<CreateTempleScreen> createState() => _CreateTempleScreenState();
}

class _CreateTempleScreenState extends State<CreateTempleScreen> {
  late CreateTempleBloc _bloc;
  final GlobalKey galleryKey = GlobalKey();
  final GlobalKey doneButton = GlobalKey();
  final TextEditingController _searchController = TextEditingController();
  final List<String> selectedIndex = [];
  final ValueNotifier<int> selectedDev = ValueNotifier<int>(0);
  final TextEditingController _nameController = TextEditingController();
  List<DietyModel> tempList = [];
  List<DietyModel> allDeity = [];
  List<DietyModel> filteredDeity = [];
  String downloadPercentageWithMessage = '';
  final SecureStorage prefs = SecureStorage();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ShowCaseWidget.of(context).startShowCase([galleryKey, doneButton]),
    );
    _bloc = CreateTempleBloc(repository: TempleRepoImpl())
      ..add(GetAllDeity(isFirst: false, isALl: false));
    super.initState();
  }

  void _filterDeity(String query) {
    final lowerQuery = query.toLowerCase();
    setState(() {
      filteredDeity = allDeity
          .where((deity) => deity.name.toLowerCase().contains(lowerQuery))
          .toList();
    });
  }

  storeTempleId(int index) async {
    await prefs.write(
        key: SecureStorageEnum.isLastTempleId.name, value: index.toString());

    print("......storindex......$index");
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: appLocalization.chooseyourdeity),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: BlocProvider(
            create: (context) => _bloc,
            child: BlocListener<CreateTempleBloc, CreateTempleState>(
              listener: (context, state) {
                if (state is GetDeityState) {
                  allDeity = state.allDeity
                      .map((e) => DietyModel(
                          e.parentId,
                          e.thumbnailUrl,
                          e.dietyName,
                          e.beejMantraUrl,
                          e.stotraUrl,
                          e.deityData,
                          e.alreadySelected,

                  ))
                      .toList();
                  filteredDeity = List.from(allDeity);
                  setState(() {});

                  selectedIndex.addAll(filteredDeity
                      .where((e) => e.isSelected == true)
                      .map((e) => e.id.toString()));
                }

                if (state is PickedImageState) {
                  _cropImage(state.imagePath);
                }

                if (state is TempleConfigured) {
                  selectedIndex.clear();
                  selectedDev.value = 0;
                  if (state.isConfigured) {
                    Future.delayed(const Duration(seconds: 2), () {
                      if (context.mounted) context.pop();
                    });
                  } else {
                    showError(context, 'Error');
                  }
                }

                if (state is DeityUploadState) {
                  context.pop();
                  if (state.uploaded) {
                    showError(context, 'Error');
                  } else {
                    showSuccess(context, appLocalization.uploadedSuccessfully);
                  }
                  context.pop();
                  _nameController.clear();
                  _bloc.add(GetAllDeity(isFirst: false));
                }
              },
              child: Column(
                children: [
                  32.hGap,
                  Container(
                    height: 45.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: _filterDeity,
                      style: theme
                          .extension<TextStyleThemeExtension>()!
                          .regular12!
                          .copyWith(color: const Color(0xff67687C)),
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(top: 8),
                        isDense: true,
                        border: InputBorder.none,
                        hintText: appLocalization.search,
                        hintStyle: theme
                            .extension<TextStyleThemeExtension>()!
                            .regular12!
                            .copyWith(color: const Color(0xff67687C)),
                        prefixIcon: CustomSvgIcons(
                          icon: SvgIcons.searchIcon,
                          height: 20.h,
                        ),
                      ),
                    ),
                  ),
                  24.hGap,
                  filteredDeity.isNotEmpty
                      ? Expanded(
                          child: ValueListenableBuilder(
                            valueListenable: selectedDev,
                            builder: (context, val, _) {
                              return GridView.builder(
                                itemCount: filteredDeity.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.8,
                                  crossAxisSpacing: 5,
                                  mainAxisSpacing: 5,
                                ),
                                itemBuilder: (context, index) {
                                  final item = filteredDeity[index];
                                  return GestureDetector(
                                    onTap: () {
                                      if (selectedIndex
                                          .contains(item.id.toString())) {
                                        selectedIndex
                                            .remove(item.id.toString());
                                        tempList.removeWhere(
                                            (e) => e.id == item.id);
                                      } else {
                                        print(
                                            ".......ajmal..22222......$selectedIndex");
                                        print(
                                            ".......ajmal........$selectedIndex");
                                        print(
                                            ".......ajmal........$selectedIndex");
                                        print(
                                            ".......ajmal........$selectedIndex");
                                        print(
                                            ".......ajmal........$selectedIndex");
                                        print(
                                            ".......ajmal........$selectedIndex");
                                        print(
                                            ".......ajmal........$selectedIndex");
                                        if (selectedIndex.length < 5) {
                                          selectedIndex.add(item.id.toString());
                                          tempList.add(item);
                                        } else {
                                          _showCustomBottomSheet(
                                              context, false);
                                        }
                                      }
                                      selectedDev.value = selectedIndex.length;
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: selectedIndex
                                                .contains(item.id.toString())
                                            ? const Color(0xffCD9738)
                                            : null,
                                      ),
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          gradient: selectedIndex
                                                  .contains(item.id.toString())
                                              ? theme
                                                  .extension<CustomCardTheme>()!
                                                  .outLineBorderGradient
                                              : theme
                                                  .extension<CustomCardTheme>()!
                                                  .outLineDisableBorderGradient,
                                        ),
                                        child: Container(
                                          height: 194.h,
                                          width: 160.w,
                                          margin: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: Colors.white,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 15, left: 8, right: 8),
                                                child: Container(
                                                  height: 158.h,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    image: DecorationImage(
                                                      image: NetworkImage(
                                                          item.imageUrl),
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              10.hGap,
                                              TextWidget(
                                                textContent: item.name,
                                                tStyle: theme
                                                    .extension<
                                                        TextStyleThemeExtension>()!
                                                    .bold14!
                                                    .copyWith(
                                                        color: Colors.black),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        )
                      : Text(_searchController.text.isNotEmpty
                          ? 'No results found'
                          : ''),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Showcase(
        key: doneButton,
        description: 'Click on ‘done’ & proceed to your temple!',
        child: Container(
          height: 90.h,
          padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
          child: ValueListenableBuilder(
            valueListenable: selectedDev,
            builder: (context, val, _) {
              return CommonElevatedButton(
                onPressed: selectedIndex.length < 5
                    ? () => _showCustomBottomSheet(context, true)
                    : () async {
                        // selectedIndex.addAll(filteredDeity
                        //     .where((e) => e.isSelected == true)
                        //     .map((e) => e.id.toString()));
                        if (selectedIndex.isNotEmpty) {
                          for (var i in tempList) {
                            await downloadAndSaveFile(
                              i.beejMantraUrl,
                              '${i.name}-beejMantra.mp3',
                              i.id,
                              i.imageUrl,
                              i.imageList,
                            );
                            await downloadAndSaveFile(
                              i.stotraUrl,
                              '${i.name}-stotra.mp3',
                              i.id,
                              i.imageUrl,
                              i.imageList,
                            );
                          }

                          storeTempleId(int.parse(selectedIndex.last));
                          HiveHelper.saveSelectedDeities(
                            selectedIndex.map((e) => int.parse(e)).toList(),
                          ).then((v) {
                            List<LocalTemple> selectedData =
                                HiveHelper.getSelectedFiles();
                            print(
                                "Selected IDs: ${selectedData.map((e) => e.id)}");
                          });
                          _bloc.add(ConfigTemple(ids: selectedIndex));
                        }
                      },
                label: downloadPercentageWithMessage.isNotEmpty
                    ? downloadPercentageWithMessage
                    : appLocalization.done,
                isDisable: downloadPercentageWithMessage.isNotEmpty ||
                    selectedIndex.isEmpty,
              );
            },
          ),
        ),
      ),
    );
  }

  void showError(BuildContext context, String message) {
    showCustomBottomSheet(
      context: context,
      message: message,
      isError: true,
    );
    Future.delayed(const Duration(seconds: 2))
        .whenComplete(() => context.pop());
  }

  void showSuccess(BuildContext context, String message) {
    showCustomBottomSheet(
      context: context,
      message: message,
      isError: false,
    );
    Future.delayed(const Duration(seconds: 2))
        .whenComplete(() => context.pop());
  }

  void showCustomBottomSheet({
    required BuildContext context,
    required String message,
    required bool isError,
  }) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: 70,
        outerPadding: EdgeInsets.zero,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.check_circle_outline_sharp,
                  color: Colors.green,
                ),
                const SizedBox(
                  width: 4,
                ),
                Text(
                  message,
                  style: TextStyle(
                      color: isError ? Colors.red : Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<(String, String)> downloadAndSaveFile(
    String audioUrl,
    String fileName,
    int deityId,
    String imageUrl,
    List<String> imageList,
  ) async {
    LocalTemple? existingFile = HiveHelper.getFileByDeityId(deityId);

    if (existingFile != null &&
        ((fileName.contains("beejMantra") &&
                existingFile.beejMantraPath.isNotEmpty) ||
            (fileName.contains("stotra") &&
                existingFile.stotraPath.isNotEmpty))) {
      print("$fileName already exists in Hive. Skipping download.");
      return fileName.contains("beejMantra")
          ? (existingFile.beejMantraPath, existingFile.imagePath)
          : (existingFile.stotraPath, existingFile.imagePath);
    }

    Directory appDocDir = await getApplicationDocumentsDirectory();
    String audioPath = "${appDocDir.path}/$fileName";
    String mainImagePath = '${appDocDir.path}/$deityId.jpg';
    List<String> downloadedImagePaths = [];

    try {
      // Download audio file
      var response = await Dio().download(audioUrl, audioPath,
          onReceiveProgress: (received, total) {
        if (total <= 0) {
          downloadPercentageWithMessage = '';
          return;
        }
        final percentage = (received / total * 100).toStringAsFixed(0);
        print('percentage: $percentage');
        setState(() {
          if (fileName.contains('beejMantra')) {
            downloadPercentageWithMessage =
                'Setting up Beej Mantra $percentage%';
          } else if (fileName.contains('stotra')) {
            downloadPercentageWithMessage = 'Setting up Stotra $percentage%';
          } else {
            downloadPercentageWithMessage = 'Creating your temple $percentage%';
          }
        });
      });

      // Download main image
      var imageRes = await Dio().download(imageUrl, mainImagePath);

      // Download additional images
      for (int i = 0; i < imageList.length; i++) {
        final imageUrl = imageList[i];
        final localPath = '${appDocDir.path}/$deityId-extra-$i.jpg';
        final extraRes = await Dio().download(imageUrl, localPath);
        if (extraRes.statusCode == 200) {
          downloadedImagePaths.add(localPath);
        } else {
          print('Failed to download extra image: $imageUrl');
        }
      }

      if (response.statusCode == 200 && imageRes.statusCode == 200) {
        print("$fileName downloaded successfully!");
        print("downloadedImagePaths");
        print(downloadedImagePaths.length);
        print(downloadedImagePaths.first);
        print(downloadedImagePaths);
        LocalTemple newFile = LocalTemple(
          id: deityId,
          beejMantraPath: fileName.contains("beejMantra")
              ? audioPath
              : (existingFile?.beejMantraPath ?? ""),
          stotraPath: fileName.contains("stotra")
              ? audioPath
              : (existingFile?.stotraPath ?? ""),
          imagePath: mainImagePath,
          extraImagePaths: downloadedImagePaths,
        );
        await HiveHelper.saveFile(newFile);
        return (audioPath, mainImagePath);
      } else {
        throw Exception("Failed to download $fileName or image");
      }
    } catch (e) {
      print("Error downloading $fileName: $e");
      return ("", "");
    }
  }

  _showCustomBottomSheet(BuildContext context, bool isMinimum) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: Colors.white,
      elevation: 0,
      context: context,
      isScrollControlled: false,
      builder: (context) {
        return CustomBottomSheetContent(
          height: 90.h,
          outerPadding: EdgeInsets.zero,
          widget: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomSvgIcons(
                icon: SvgIcons.closeCircleIcon,
                color: Colors.red,
              ),
              10.wGap,
              TextWidget(
                textContent:
                    isMinimum ? 'Minimum 5' : 'Limit exceeded (maximum 5).',
                tStyle: theme
                    .extension<TextStyleThemeExtension>()!
                    .semiBold16!
                    .copyWith(color: Colors.black),
              )
            ],
          ),
        );
      },
    );
  }

  _formCustomBottomSheet(BuildContext context, String imagePath) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: Colors.white,
      elevation: 0,
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: CustomBottomSheetContent(
            height: 220.h,
            outerPadding: EdgeInsets.zero,
            widget: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      textContent: 'Enter deity name',
                      tStyle: theme
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(
                            color: Colors.black,
                          ),
                      tAlign: TextAlign.center,
                    ),
                    CustomSvgIcons(
                      height: 15.h,
                      icon: SvgIcons.closeIcon,
                      onTap: () {
                        context.pop();
                      },
                    ),
                  ],
                ),
                20.hGap,
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  height: 45.h,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        isDense: true,
                      ),
                      textAlign: TextAlign.start,
                      textAlignVertical: TextAlignVertical.center,
                    ),
                  ),
                ),
                20.hGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: CommonElevatedButton(
                        isDisable: true,
                        isBorderEnable: true,
                        bgColor: Colors.white,
                        width: 163.w,
                        label: 'Cancel',
                        textColor: Colors.black,
                        labelTStyle: theme
                            .extension<TextStyleThemeExtension>()!
                            .semiBold16!
                            .copyWith(
                              color: Colors.black,
                            ),
                      ),
                    ),
                    CommonElevatedButton(
                      onPressed: () {
                        if (_nameController.text.isNotEmpty) {
                          _bloc.add(PostNewDeity(
                              imagePath: imagePath,
                              nameOfDeity: _nameController.text));
                        }
                      },
                      width: 163.w,
                      label: 'Done',
                      labelTStyle: theme
                          .extension<TextStyleThemeExtension>()!
                          .semiBold16!
                          .copyWith(
                            color: Colors.white,
                          ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _cropImage(String cropImage) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: cropImage,
      compressFormat: ImageCompressFormat.jpg,
      compressQuality: 100,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: '',
          hideBottomControls: true,
          toolbarColor: Theme.of(context).primaryColor,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: false,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPresetCustom(),
          ],
        ),
        IOSUiSettings(
          title: '',
          hidesNavigationBar: true,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPresetCustom(),
          ],
        ),
        WebUiSettings(
          context: context,
          presentStyle: WebPresentStyle.dialog,
          size: const CropperSize(
            width: 520,
            height: 520,
          ),
        ),
      ],
    );
    if (croppedFile != null) {
      // String imagePath = croppedFile.path;
      if (mounted) {
        _formCustomBottomSheet(context, croppedFile.path);
      }
    }
  }
}

// class _CreateTempleScreenState extends State<CreateTempleScreen> {
//   late CreateTempleBloc _bloc;
//   final GlobalKey galleryKey = GlobalKey();
//   final GlobalKey doneButton = GlobalKey();
//   final TextEditingController _searchController = TextEditingController();
//   final List<String> selectedIndex = [];
//   final ValueNotifier<int> selectedDev = ValueNotifier<int>(0);
//   final TextEditingController _nameController = TextEditingController();
//   List<DietyModel> tempList = [];
//   String downloadPercentageWithMessage = '';
//   List<DietyModel> filteredDeity = [];
//
//   @override
//   void initState() {
//     WidgetsBinding.instance.addPostFrameCallback(
//       (_) => ShowCaseWidget.of(context).startShowCase([galleryKey, doneButton]),
//     );
//     _bloc = CreateTempleBloc(repository: TempleRepoImpl())
//       ..add(GetAllDeity(isFirst: false, isALl: false));
//     super.initState();
//   }
//
//   void _filterDeity(String query) {
//     final lowerQuery = query.toLowerCase();
//     setState(() {
//       filteredDeity = tempList
//           .where((deity) => deity.name.toLowerCase().contains(lowerQuery))
//           .toList();
//       tempList = filteredDeity;
//     });
//     print(filteredDeity.length);
//     print(filteredDeity.length);
//     print(filteredDeity.length);
//     print(filteredDeity.length);
//     print(filteredDeity.length);
//     print(filteredDeity.length);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final appLocalization = AppLocalizations.of(context)!;
//     final theme = Theme.of(context);
//     return CustomScaffold(
//       backgroundColor: Colors.white,
//       appBar: CustomAppBar(
//         title: appLocalization.chooseyourdeity,
//       ),
//       body:
//       SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 15.w),
//           child: BlocProvider(
//             create: (context) => _bloc,
//             child: BlocListener<CreateTempleBloc, CreateTempleState>(
//               listener: (context, state) {
//                 if (state is PickedImageState) {
//                   _cropImage(state.imagePath);
//                 }
//                 if (state is TempleConfigured) {
//                   selectedIndex.clear();
//                   selectedDev.value = selectedIndex.length;
//                   if (state.isConfigured) {
//                     // CustomSnackBar(
//                     //         context: context,
//                     //         message: appLocalization.uploadedSuccessfully)
//                     //     .showSuccess();
//                     // showSuccess(context, 'Uploaded Successfully');
//                     Future.delayed(const Duration(seconds: 2), () {
//                       if (context.mounted) {
//                         context.pop();
//                       }
//                     });
//                   } else {
//                     showError(context, 'Error');
//                   }
//                 }
//                 if (state is DeityUploadState) {
//                   context.pop();
//                   if (state.uploaded) {
//                     showError(context, 'Error');
//                   } else {
//                     showSuccess(
//                         context,
//                         appLocalization
//                             .uploadedSuccessfully); // Success message
//                   }
//                   context.pop();
//                   _nameController.clear();
//                   _bloc.add(GetAllDeity(isFirst: false));
//                 }
//               },
//               child: Column(
//                 children: [
//                   32.hGap,
//                   Container(
//                     height: 45.h,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.5),
//                           spreadRadius: 0,
//                           blurRadius: 10,
//                           offset: const Offset(0, 5),
//                         ),
//                       ],
//                     ),
//                     child: TextField(
//                       onChanged: (text) {
//                         _filterDeity(text);
//                       },
//
//                       // onChanged: (text) {
//                       //
//                       //   _bloc.add(SearchEvent(query: text));
//                       // },
//                       controller: _searchController,
//                       style: theme
//                           .extension<TextStyleThemeExtension>()!
//                           .regular12!
//                           .copyWith(
//                             color: const Color(0xff67687C),
//                           ),
//                       textAlignVertical: TextAlignVertical.top,
//                       decoration: InputDecoration(
//                         contentPadding: EdgeInsets.only(top: 8),
//                         isDense: true,
//                         border: InputBorder.none,
//                         focusedErrorBorder: InputBorder.none,
//                         focusedBorder: InputBorder.none,
//                         enabledBorder: InputBorder.none,
//                         errorBorder: InputBorder.none,
//                         hintText: appLocalization.search,
//                         hintStyle: theme
//                             .extension<TextStyleThemeExtension>()!
//                             .regular12!
//                             .copyWith(
//                               color: const Color(0xff67687C),
//                             ),
//                         prefixIcon: CustomSvgIcons(
//                           icon: SvgIcons.searchIcon,
//                           height: 20.h,
//                         ),
//                       ),
//                     ),
//                   ),
//                   24.hGap,
//                   BlocBuilder<CreateTempleBloc, CreateTempleState>(
//                     buildWhen: (pre, cur) {
//                       return (cur is GetDeityState);
//                     },
//                     builder: (context, state) {
//                       if (state is GetDeityState) {
//                         if (state.allDeity.isNotEmpty) {
//                           return SizedBox(
//                             height: 610.h,
//                             child: ValueListenableBuilder(
//                               valueListenable: selectedDev,
//                               builder: (context, val, _) {
//                                 return GridView.builder(
//                                   itemCount: state.allDeity.length,
//                                   gridDelegate:
//                                       const SliverGridDelegateWithFixedCrossAxisCount(
//                                     crossAxisCount: 2,
//                                     childAspectRatio: 0.8,
//                                     crossAxisSpacing: 5,
//                                     mainAxisSpacing: 5,
//                                   ),
//                                   itemBuilder:
//                                       (BuildContext context, int index) {
//                                     return GestureDetector(
//                                       onTap: () {
//                                         if (selectedIndex.contains(state
//                                             .allDeity[index].parentId
//                                             .toString())) {
//                                           selectedIndex.remove(state
//                                               .allDeity[index].parentId
//                                               .toString());
//                                           tempList.remove(
//                                             DietyModel(
//                                                 state.allDeity[index].parentId,
//                                                 state.allDeity[index]
//                                                     .parentDietyUrl,
//                                                 state.allDeity[index].parentId
//                                                     .toString(),
//                                                 state.allDeity[index]
//                                                     .beejMantraUrl,
//                                                 state.allDeity[index].stotraUrl,
//                                                 state
//                                                     .allDeity[index].deityData),
//                                           );
//                                           print('removed at $index');
//                                         } else {
//                                           if (selectedIndex.length < 5) {
//                                             selectedIndex.add(state
//                                                 .allDeity[index].parentId
//                                                 .toString());
//                                             tempList.add(
//                                               DietyModel(
//                                                   state
//                                                       .allDeity[index].parentId,
//                                                   state.allDeity[index]
//                                                       .parentDietyUrl,
//                                                   state.allDeity[index].parentId
//                                                       .toString(),
//                                                   state.allDeity[index]
//                                                       .beejMantraUrl,
//                                                   state.allDeity[index]
//                                                       .stotraUrl,
//                                                   state.allDeity[index]
//                                                       .deityData),
//                                             );
//                                             print('added $index');
//                                           } else {
//                                             _showCustomBottomSheet(
//                                                 context, false);
//                                           }
//                                         }
//                                         selectedDev.value =
//                                             selectedIndex.length;
//                                       },
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius:
//                                               BorderRadius.circular(12),
//                                           color: selectedIndex.contains(state
//                                                   .allDeity[index].parentId
//                                                   .toString())
//                                               ? const Color(0xffCD9738)
//                                               : null,
//                                         ),
//                                         child: DecoratedBox(
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             gradient: selectedIndex.contains(
//                                                     state.allDeity[index]
//                                                         .parentId
//                                                         .toString())
//                                                 ? theme
//                                                     .extension<
//                                                         CustomCardTheme>()!
//                                                     .outLineBorderGradient
//                                                 : theme
//                                                     .extension<
//                                                         CustomCardTheme>()!
//                                                     .outLineDisableBorderGradient,
//                                           ),
//                                           child: Container(
//                                             height: 194.h,
//                                             width: 160.w,
//                                             margin: const EdgeInsets.all(2),
//                                             decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(12),
//                                               color: Colors.white,
//                                             ),
//                                             child: Column(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.start,
//                                               children: [
//                                                 Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                           top: 20,
//                                                           left: 8,
//                                                           right: 8),
//                                                   child: Container(
//                                                     height: 158.h,
//                                                     decoration: BoxDecoration(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               12),
//                                                       color: Colors.green,
//                                                       image: DecorationImage(
//                                                         image: NetworkImage(
//                                                           state.allDeity[index]
//                                                               .thumbnailUrl,
//                                                         ),
//                                                         fit: BoxFit.fill,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 10.hGap,
//                                                 TextWidget(
//                                                   textContent: state
//                                                       .allDeity[index]
//                                                       .dietyName,
//                                                   tStyle: theme
//                                                       .extension<
//                                                           TextStyleThemeExtension>()!
//                                                       .bold14!
//                                                       .copyWith(
//                                                         color: Colors.black,
//                                                       ),
//                                                 )
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     );
//                                   },
//                                 );
//                               },
//                             ),
//                           );
//                         } else {
//                           return Padding(
//                             padding: const EdgeInsets.all(10.0),
//                             child: SizedBox(
//                               child: Text(_searchController.text.isNotEmpty
//                                   ? 'No results found'
//                                   : ""),
//                             ),
//                           );
//                         }
//                       } else {
//                         return const SizedBox.shrink();
//                       }
//                     },
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       bottomSheet: Showcase(
//         key: doneButton,
//         description: 'Click on ‘done’ & proceed to your temple!',
//         child: Container(
//           height: 90.h,
//           padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
//           child: ValueListenableBuilder(
//               valueListenable: selectedDev,
//               builder: (context, val, _) {
//                 return CommonElevatedButton(
//                   onPressed: selectedIndex.length < 5
//                       ? () {
//                           _showCustomBottomSheet(context, true);
//                         }
//                       : () async {
//                           if (selectedIndex.isNotEmpty) {
//                             for (var i in tempList) {
//                               await downloadAndSaveFile(
//                                   i.beejMantraUrl,
//                                   '${i.name}-beejMantra.mp3',
//                                   int.parse(i.name),
//                                   i.imageUrl,
//                                   i.imageList);
//                               await downloadAndSaveFile(
//                                   i.stotraUrl,
//                                   '${i.name}-stotra.mp3',
//                                   int.parse(i.name),
//                                   i.imageUrl,
//                                   i.imageList);
//                             }
//
//                             print(
//                                 "......selectedIndex..........$selectedIndex");
//                             HiveHelper.saveSelectedDeities(selectedIndex
//                                     .map((e) => int.parse(e))
//                                     .toList())
//                                 .then((v) {
//                               List<LocalTemple> selectedData =
//                                   HiveHelper.getSelectedFiles();
//                               print("........ceking.......${selectedData.map(
//                                 (e) => e.id,
//                               )}");
//                             });
//                             _bloc.add(ConfigTemple(ids: selectedIndex));
//                             // if (context.mounted) context.pop();
//                           }
//                         },
//                   label: downloadPercentageWithMessage.isNotEmpty
//                       ? downloadPercentageWithMessage
//                       : appLocalization.done,
//                   isDisable: downloadPercentageWithMessage.isNotEmpty ||
//                       selectedIndex.isEmpty,
//                 );
//               }),
//         ),
//       ),
//     );
//   }
//

class CropAspectRatioPresetCustom implements CropAspectRatioPresetData {
  @override
  (int, int)? get data => (2, 3);

  @override
  String get name => '2x3 (customized)';
}

class DietyModel {
  final int id;
  final String imageUrl;
  final String name;
  final String beejMantraUrl;
  final String stotraUrl;
  final List<String> imageList;
  final bool isSelected;

  const DietyModel(this.id, this.imageUrl, this.name, this.beejMantraUrl,
      this.stotraUrl, this.imageList, this.isSelected);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DietyModel) return false;
    return other.imageUrl == imageUrl;
    // && other.i == name;
  }

  @override
  int get hashCode => imageUrl.hashCode ^ id.hashCode;
}

Future<String> getLocalImagePath(String name) async {
  print('inside get Local image Path');
  String data = '';
  if (appDir == null) {
    final directory = await getApplicationDocumentsDirectory();
    appDir = directory;
  } else {
    data = '${appDir?.path}/$name.jpg';
  }
  return data;
}

Future<File> downloadAndSaveImage(String imageUrl, String name) async {
  print('on download');
  final path = await getLocalImagePath(name);
  final file = File(path);
  try {
    var response = await Dio().download(imageUrl, path);
    if (response.statusCode == 200) {
      print('downloaded successfully!!!');
      return file;
    } else {
      throw Exception("Failed to download image");
    }
  } catch (e) {
    print("Error downloading image: $e");
    rethrow;
  }
}
