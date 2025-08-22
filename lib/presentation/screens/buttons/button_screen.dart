import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonScreen extends StatelessWidget {
  static const name = 'button_screen';
  const ButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons Screen'),
      ),
      body: _ButtonsView(),
      floatingActionButton: FloatingActionButton(
        child: const Icon( Icons.arrow_back_ios_new_rounded),
        onPressed: () {
          context.pop();
        }),
    );
  }
}

class _ButtonsView extends StatelessWidget {

  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;


    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: () {}, 
          child: const Text('Elevated Button')),
          const ElevatedButton(onPressed: null, 
          child: Text('Elevated Button Disabled')),
          ElevatedButton.icon(onPressed: () {}, label: const Text('Elevated Icon'), 
          icon: Icon(Icons.access_alarm_rounded)),
          FilledButton(onPressed: () {}, child: const Text('Filled Button')),
          FilledButton.icon(onPressed: (){}, label: const Text('Filled Icon'), icon: const Icon(Icons.accessibility_new)),
          OutlinedButton(onPressed: () {}, child: const Text('Outline')),
          OutlinedButton.icon(onPressed: () {}, label: const Text('Outline icon'), icon: const Icon(Icons.terminal)),
          TextButton(onPressed: () {}, child: const Text('Text')),
          TextButton.icon(onPressed: () {}, icon: Icon(Icons.account_box_outlined), label: Text('Text Icon')),

          const CustomButton(),



          IconButton(onPressed: (){}, icon: const Icon(Icons.app_blocking_rounded)),
          IconButton(onPressed: () {}, icon: Icon(Icons.app_registration_rounded), style: ButtonStyle(
            backgroundColor: MaterialStatePropertyAll(colors.primary),
            iconColor: MaterialStatePropertyAll(colors.primary)
          ),) ],
        )
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: colors.primary,
        child: InkWell(
          onTap: (){},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text('Hola mundo', style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}