import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mse/config.dart';

class NewsCardLayout extends MultiChildLayoutDelegate {
  NewsCardLayout();

  static const String description = 'description';

  @override
  void performLayout(Size size) {
    layoutChild(
        description,
        new BoxConstraints.loose(
          new Size(size.width, size.height),
        ));

    positionChild(description, new Offset(0.0, 0));
  }

  @override
  bool shouldRelayout(NewsCardLayout oldDelegate) => false;
}

class NewsCard extends StatelessWidget {
  const NewsCard({Key? key, required this.description}) : super(key: key);

  final String description;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return new Card(
      child: new Container(
        height: SizeConfig.heightMultiplier! * 10,
        color: Colors.yellow,
        width: SizeConfig.widthMultiplier! * 94,
        // padding: const EdgeInsets.all(2),
        child: new CustomMultiChildLayout(
          delegate: new NewsCardLayout(),
          children: <Widget>[
            new LayoutId(
              id: NewsCardLayout.description,
              child: new LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  final TextStyle style = TextStyle(
                      color: Colors.black,
                      fontSize: SizeConfig.heightMultiplier! * 3);
                  return new Text(
                    description,
                    maxLines: (constraints.biggest.height /
                            (SizeConfig.heightMultiplier! * 3))
                        .floor(),
                    //  style: style,
                    overflow: TextOverflow.ellipsis,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
