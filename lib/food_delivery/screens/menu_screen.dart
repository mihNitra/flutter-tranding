import'package:flutter/material.dart';

class UncontainedLayoutCard extends StatelessWidget {

  final NameInfo nameInfo;

  const UncontainedLayoutCard({
    super.key,

    required this.nameInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.grey)),
      elevation: 0,
      child: Center(
        child: Text(
          nameInfo.label,
          overflow: TextOverflow.clip,
          softWrap: false,
          style: Theme.of(context,)
              .textTheme
              .headlineLarge
              ?.copyWith(color: Colors.black, fontSize: 20),
        ),
      ),
    );
  }
}

// Enum with string values
enum NameInfo {
  name0('All'),
  name1('Pizza'),
  name2('Burgers'),
  name3('Asian'),
  name4('Italia'),
  name5('Mexican');

  final String label;
  const NameInfo(this.label);
}
