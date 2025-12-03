import 'package:abc_mobile/objects/auth.dart';
import 'package:abc_mobile/service/auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UserAvatar extends StatefulWidget {
  final double size;
  final User author;

  const UserAvatar({super.key, required this.author, this.size = 16});

  @override
  State<UserAvatar> createState() => UserAvatarState();
}

class UserAvatarState extends State<UserAvatar> {
  String? avatarUrl;
  @override
  void initState() {
    if (widget.author.avatar.isNotEmpty) {
      avatarUrl = widget.author.getAvatarUrl();
    }
    auth().addSingleListener(singleListener);
    super.initState();
  }

  void singleListener(AuthType type, {item}) {
    switch (type) {
      case AuthType.updateavatar:
        setState(() {
          avatarUrl = "${avatarUrl!} ";
        });
        break;
      default:
        break;
    }
  }

  @override
  void dispose() {
    auth().removeSingleListener(singleListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: widget.author.avatar.isNotEmpty
          ? CircleAvatar(
              radius: widget.size,
              backgroundImage: NetworkImage(avatarUrl!),
            )
          : InitialsAvatar(
              initials: getFirstTwoLetters(widget.author.username!),
              radius: widget.size,
              user_key: 0,
            ),
    );
  }
}

String getFirstTwoLetters(String name) {
  if (name.length >= 2) {
    return name.substring(0, 2).toUpperCase();
  } else if (name.isNotEmpty) {
    return name[0].toUpperCase();
  }
  return '';
}

Color getUserAvatarNameColor(User user, List<Color> colors) =>
    colors[user.id.hashCode % colors.length];

/// Returns user initials (can have only first letter of firstName/lastName or both).
String getUserInitials(User user) {
  var initials = '';

  if ((user.username ?? '').isNotEmpty) {
    initials += user.username![0].toUpperCase();
  }
  return initials.trim();
}

/// Returns user name as joined firstName and lastName.
String getUserName(User user) => user.username!.trim();

/// Returns formatted date used as a divider between different days in the
/// chat history.
String getVerboseDateTimeRepresentation(
  DateTime dateTime, {
  DateFormat? dateFormat,
  String? dateLocale,
  DateFormat? timeFormat,
}) {
  final formattedDate = dateFormat != null
      ? dateFormat.format(dateTime)
      : DateFormat.MMMd(dateLocale).format(dateTime);
  final formattedTime = timeFormat != null
      ? timeFormat.format(dateTime)
      : DateFormat.Hm(dateLocale).format(dateTime);
  final localDateTime = dateTime.toLocal();
  final now = DateTime.now();

  if (localDateTime.day == now.day &&
      localDateTime.month == now.month &&
      localDateTime.year == now.year) {
    return formattedTime;
  }

  return '$formattedDate, $formattedTime';
}

class InitialsAvatar extends StatefulWidget {
  final String initials;
  final double radius;
  final int user_key;
  final bool isOnline;

  const InitialsAvatar({
    required this.initials,
    required this.user_key,
    this.radius = 20.0,
    this.isOnline = false,
  });

  @override
  _InitialsAvatarState createState() => _InitialsAvatarState();
}

class _InitialsAvatarState extends State<InitialsAvatar> {
  bool isOnline = false;
  final List<Color> _colors = avatarColors;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    /***********************/
    /* Remove the Listener */
    /***********************/
    super.dispose();
  }

  Color _getColorFromInitials(String initials) {
    int hash = initials.codeUnits.fold(0, (sum, code) => sum + code);
    return _colors[hash % _colors.length];
  }

  Color _getTextColor(Color backgroundColor) {
    return backgroundColor.computeLuminance() > 0.5
        ? Colors.black54
        : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = _getColorFromInitials(widget.initials);
    final textColor = _getTextColor(backgroundColor);

    return Stack(
      children: [
        Container(
          width: widget.radius * 2,
          height: widget.radius * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white, // Border color
              width: 1.0, // Border width
            ),
          ),
          child: CircleAvatar(
            backgroundColor: backgroundColor,
            radius: widget.radius,
            child: Text(
              widget.initials,
              style: TextStyle(
                color: textColor,
                fontSize: widget.radius * 0.8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

final List<Color> avatarColors = [
  Colors.red,
  Colors.green,
  Colors.blue,
  Color(0xFFFFA07A), // lightSalmon
  Colors.purple,
  Colors.pink,
  Colors.teal,
  Colors.brown,
  Colors.amber,
  Colors.cyan,
  Colors.black,
  Colors.indigo,
  Colors.lime,
  Colors.yellow,
  Colors.deepPurple,
  Colors.black12,
  Colors.lightBlue,
  Colors.lightGreenAccent,
  Color(0xFFFFFFE0), // lightYellow
  Color(0xFFFFB6C1), // lightPink
  Color(0xFFE0FFFF), // lightCyan
  Color(0xFFF08080), // lightCoral
  Color(0xFFFAFAD2), // lightGoldenrodYellow
  Colors.orange,
  Color(0xFF20B2AA), // lightSeaGreen
  Color(0xFF87CEFA), // lightSkyBlue
  Color(0xFFB0C4DE), // lightSteelBlue
];
