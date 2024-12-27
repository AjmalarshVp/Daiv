import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

import '../../../../common_import.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../../utils/constants/routes_name.dart';

class QuizLp extends StatefulWidget {
  const QuizLp({super.key});

  @override
  State<QuizLp> createState() => _QuizLpState();
}

class _QuizLpState extends State<QuizLp> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Quiz'),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AssetsPath.bg,
              ),
              fit: BoxFit.fill,
            ),
          ),
          child:  Padding(
            padding: const EdgeInsets.symmetric(vertical: 80.0),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(AssetsPath.quizLp),
                  36.hGap,
                  Text(
                    'Brain Battle',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff0D0C11),
                    ),
                  ),
                  24.hGap,
                  SizedBox(
                    width: 263,
                    height: 44,
                    child: Text(
                      '"Test your knowledge and win exciting rewards!"',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff2C2C39),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  30.hGap,
                 CommonElevatedButton(label: 'Play now !',
                   onPressed:(){ context.push(Routes.quizScreen);}

                 )
                ],
              ),
          ),

        ),
      ),
    );
  }
}
