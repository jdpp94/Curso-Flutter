import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title, this.caption, this.imageUrl);
}

final slides = <SlideInfo>[
  SlideInfo('Busca la comida', 'Et ipsum commodo sunt officia reprehenderit in cillum voluptate velit pariatur excepteur aliqua.', 'assets/images/1.png'),
  SlideInfo('Entrega rapida','Velit laborum incididunt eiusmod consectetur deserunt.', 'assets/images/2.png'),
  SlideInfo('Disfruta tu comida', 'In sit esse commodo sit velit ipsum ea aliquip velit amet.', 'assets/images/3.png')
];
class AppTutorialScreen extends StatefulWidget {
  static const name = 'app_tutorial_screen';
  const AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  final PageController pageviewController = PageController();
  bool endReached = false;
  @override
  void initState() {
    super.initState();
    pageviewController.addListener(
      (){
        final page = pageviewController.page ?? 0;
        if(!endReached && page >= (slides.length - 1.5)) {
          setState(() {
            endReached = true;
          });
        }
        //print('${pageviewController.page}');
      });
  }

  @override
  void dispose() {
    pageviewController.dispose();
    super.dispose();
  }
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: pageviewController,
            physics: const BouncingScrollPhysics(),
            children: slides.map(
              (slideData) => _Slide(
                title: slideData.title, 
                caption: slideData.caption, 
                imageUrl: slideData.imageUrl
                )).toList(),
            ),
            Positioned(
              right: 20,
              top: 50,
              child: TextButton(
                onPressed: () => context.pop(), child: const Text('Salir'))),
            endReached ? Positioned(
              bottom: 30,
              right: 30,
              child: FadeInRight(
                from: 15,
                delay: const Duration(seconds: 1),
                child: FilledButton(
                  onPressed: () => context.pop(), 
                  child: const Text('Comenzar') ),
              )) : const SizedBox()
        ],
      ),
      );
  }
}

class _Slide extends StatelessWidget {
  final String title;
  final String caption;
  final String imageUrl;

  const _Slide({required this.title, required this.caption, required this.imageUrl});

  @override
  Widget build(BuildContext context) {

    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.bodySmall;
    return Padding(
      padding: const EdgeInsets.symmetric(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image(image: AssetImage(imageUrl)),
          const SizedBox(height: 20),
          Text(title, style: titleStyle,),
          const SizedBox(height: 10),
          Text(caption, style: captionStyle),
        ],
      ),);
  }
}