import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});
  static const name = 'counter_screen';


  @override
  Widget build(BuildContext context,WidgetRef ref) {

    //final clickCounter = ref.watch(counterProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Screen'),
      ),
      body: Center(
        child: Text('Valor: 10', style: Theme.of(context).textTheme.titleLarge) ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {}),
    );
  }
}