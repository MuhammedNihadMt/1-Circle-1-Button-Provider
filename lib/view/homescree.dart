import 'package:flutter/material.dart';
import 'package:newproject1/controller/colorprovider.dart';
import 'package:provider/provider.dart';

class Homescree extends StatelessWidget {
  const Homescree({super.key});

  @override
  Widget build(BuildContext context) {
    final firstColor = context.select<Colorprovider, Color>(
      (c) => c.colormodel.firstCircleColor,
    );

    return Scaffold(
      appBar: AppBar(title: Text("Provider Circle"), centerTitle: true),

      body: Center(
        child: Padding(
        padding: EdgeInsets.all(16),

        child: Column(
              mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 250,
              width: 250,

              alignment: Alignment.center,

              decoration: ShapeDecoration(
                color: firstColor,

                shape: CircleBorder(side: BorderSide()),
              ),

              child: Text("Circle"),
            ),

            SizedBox(height: 16),

            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () {
                context.read<Colorprovider>().changeFirstCircleColor();
              },
              child: Text("Circle"),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
