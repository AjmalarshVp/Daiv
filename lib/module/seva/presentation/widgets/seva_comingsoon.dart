import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class SevaComingsoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          width: double.infinity,
          height: 400,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius:  BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFAE6F29),
                      Color(0xFFF2CF66),
                      Color(0xFFFFEAAE),
                      Color(0xFFCD9738),
                    ],

                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.all(1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:  BorderRadius.circular(12)
                ),
                child: Column(
                  children: [
                    Container(
                      height: 70,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AssetsPath.flower),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                     Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Container(
                        height: 29.h,
                        width: 167.w,
                        decoration: BoxDecoration(
                          color: Color(0xff181822),
                          borderRadius: BorderRadius.circular(3.58)
                        ),
                        child: Center(
                          child: ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Color(0xFFAE6F29),
                                Color(0xFFF2CF66),
                                Color(0xFFFFEAAE),
                                Color(0xFFCD9738),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(bounds),
                            blendMode: BlendMode.srcIn,
                            child: const Text(
                              "Coming Soon",
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                     ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildIconCard(AssetsPath.seva, 'Seva'),
                          _buildIconCard(AssetsPath.prasad, 'Prasad'),
                          _buildIconCard(AssetsPath.donation, 'Donation'),
                          _buildIconCard(AssetsPath.state, 'State'),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        '"Our Seva section is launching soon! Prepare for personalized spiritual services and doorstep delivery of blessings."',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10,
                            color: Color(0xff020101),
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildDeityCard(AssetsPath.godlakshmi, 'Lakshmi'),
                          _buildDeityCard(AssetsPath.godGanesha, 'Ganesh'),
                          _buildDeityCard(AssetsPath.godVishnu, 'Vishnu'),
                          _buildDeityCard(AssetsPath.godShiva, 'Shiva'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconCard(String imagePath, String title) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 67.w,
              height: 75.w,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFAE6F29),
                    Color(0xFFF2CF66),
                    Color(0xFFFFEAAE),
                    Color(0xFFCD9738),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            Positioned.fill(
              child: Container(
                margin: EdgeInsets.all(1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: SizedBox(
                    height: 39,
                      width: 37,
                      child: Image.asset(imagePath)),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600,color: Color(0xff020101)),
        ),
      ],
    );
  }


  Widget _buildDeityCard(String imagePath, String name) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(height: 4),
        Text(
          name,
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600,color: Color(0xff020101)),
        ),
      ],
    );
  }
}
