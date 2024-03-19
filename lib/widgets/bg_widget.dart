import 'package:flutter/material.dart';

import '../styles/images.dart';

Widget bgWidget({required Scaffold child}) {
  return Container(
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage(imgBackground),
        fit: BoxFit.fill,
      ),
    ),
    child: child,
  );
}

Widget bgWidgets({required Scaffold child}) {
  return Container(
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage("assets/icons/n.jpg"),
        fit: BoxFit.fill,
      ),
    ),
    child: child,
  );
}
