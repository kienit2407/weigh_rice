import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
final countStateProvide = StateProvider<int>((ref) {
  return 0;
});
void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends ConsumerWidget {
  const HomePage({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final counter = ref.watch(countStateProvide);

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("$counter",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w700
            ),
          ),
          Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: (){
                  ref.read(countStateProvide.notifier).state ++;
                }, 
                child: Text("Cộng"),
              ),
              ElevatedButton(
                onPressed: (){
                  ref.read(countStateProvide.notifier).state --;
                }, 
                child: Text("Trừ"),
              ),
            ],
          )
        ],
      ),
    );
  }
}
