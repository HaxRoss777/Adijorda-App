import 'package:adijorda/src/utils/app_colors.dart';
import 'package:flutter/material.dart';

class GridviewItem extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  const GridviewItem({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(130),
              child: Image.asset(
                image,
                width: screenWidth * 0.48,
                height: screenHeight * 0.2,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(fontSize: 14, color: AppColors.primary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      // --------------------cuadrado-----------------------
      // child: Card(
      //   color: AppColors.primary,
      //   child: Column(
      //     children: [
      //       Image.asset(
      //         image,
      //         width: screenWidth * 0.48,
      //         height: screenHeight * 0.2,
      //         fit: BoxFit.cover,
      //       ),
      //       SizedBox(height: 8),
      //       Text(
      //         title,
      //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      //       ),
      //       SizedBox(height: 4),
      //       Text(
      //         subtitle,
      //         style: TextStyle(fontSize: 14, color: Colors.grey[600]),
      //         textAlign: TextAlign.center,
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
