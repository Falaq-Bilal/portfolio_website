import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:website/controller/provider/design_provider.dart';
import 'package:website/view/design.dart';

main()
{
  runApp(Website());
}

class Website extends StatelessWidget {
  const Website({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=> DesignProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Design(),
      
      ),
    );
  }
}