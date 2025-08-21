import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const name = "snackbar_screen";
  const SnackbarScreen({super.key});

  void showCustomSnackbar(BuildContext context) {

    ScaffoldMessenger.of(context).clearSnackBars();
    final snackbar =  SnackBar(
      content: const Text('Hola mundo'),
      action: SnackBarAction(label: 'Ok', onPressed: () {}),
      duration: const Duration(seconds: 2));

    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }

  void openDialog(BuildContext context) {
    showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (context) =>  AlertDialog(
        title: const Text('Estas seguro?'),
        content: const Text('In elit voluptate magna eu consequat cillum non nisi irure tempor occaecat.'),
        actions: [
         TextButton(onPressed: () {context.pop();}, child: const Text('Cancelar')),
         FilledButton(onPressed: () {context.pop();}, child: const Text('Aceptar'))
        ]
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Snackbars y Dialogos'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(context: context,
                children: [
                  const Text('Cillum consectetur do exercitation ad consectetur proident nostrud id magna velit.')
                ]);
              }, 
              child: const Text('Licencias usadas')),
            FilledButton.tonal(
              onPressed: () => openDialog(context), 
              child: const Text('Mostrar dialogos'))
          ],)) ,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showCustomSnackbar(context), 
        label: Text('Mostrar snackbar'),
        icon: Icon(Icons.remove_red_eye_outlined),),
    );
  }
}