import 'package:adijorda/src/data/models/home_item.dart';
import 'package:adijorda/src/pages/home/widgets/app_drawer.dart';
import 'package:adijorda/src/pages/home/widgets/gridView_item.dart';
import 'package:adijorda/src/utils/app_colors.dart';
import 'package:adijorda/src/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: appBar(),
      drawer: drawer(),
      body: gridView(),
    );
  }

  AppBar appBar() {
    return AppBar(
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.primary),
      title: Text(
        'Adijorda',
        style: FontStyles.largeFontWeight.copyWith(fontSize: 40),
        textAlign: TextAlign.center,
      ),
      backgroundColor: Colors.black38,
    );
  }

  Drawer drawer() {
    return Drawer(
      backgroundColor: AppColors.backgroundColor,
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 45, horizontal: 15),
        child: AppDrawer(),
      ),
    );
  }

  GridView gridView() {
    final List<HomeItem> homeItems = [
      HomeItem(
        title: 'contact_collab',
        subtitle: 'Get in touch for collaborations and inquiries.',
        image: 'assets/images/contact_collab.png',
      ),
      HomeItem(
        title: 'creative_process',
        subtitle: 'Explore the journey of creativity and inspiration.',
        image: 'assets/images/creative_process.png',
      ),
      HomeItem(
        title: 'gallery_photos',
        subtitle: 'A collection of memorable moments captured in photos.',
        image: 'assets/images/gallery_photos.png',
      ),
      HomeItem(
        title: 'intrumentals',
        subtitle: 'Discover instrumental tracks and beats.',
        image: 'assets/images/intrumentals.png',
      ),
      HomeItem(
        title: 'lyrics_poems',
        subtitle: 'Dive into a world of poetic lyrics and verses.',
        image: 'assets/images/lyrics_poems.png',
      ),
      HomeItem(
        title: 'music_tracks',
        subtitle: 'Listen to  a diverse range of music tracks and genres.',
        image: 'assets/images/music_tracks.png',
      ),
    ];
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Número de columnas
        crossAxisSpacing: 8,
        mainAxisSpacing: 10,
        childAspectRatio: 0.7,
      ),
      itemCount: homeItems.length,
      itemBuilder: (context, index) {
        return GridviewItem(
          image: homeItems[index].image,
          title: homeItems[index].title,
          subtitle: homeItems[index].subtitle,
        );
      },
    );
  }
}
