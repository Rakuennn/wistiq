import 'package:flutter/material.dart';

class WistiqCard extends StatelessWidget {
  final String title;
  final void Function() onTap;
  const WistiqCard({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Material(
        child: InkWell(
          onTap: onTap,
          splashFactory: InkRipple.splashFactory,
          borderRadius: BorderRadius.all(Radius.circular(25)),
          child: Ink(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(25)),
              border: Border.fromBorderSide(BorderSide(color: Colors.white)),
            ),
            width: 336,
            height: 112,
            child: Row(
              children: [
                Expanded(
                  child: Icon(Icons.layers_outlined, color: Colors.white),
                ),
                SizedBox(width: 30),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      Text(title),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('15/30'),
                          Text('50%'),
                          LinearProgressIndicator(value: 0.1),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
