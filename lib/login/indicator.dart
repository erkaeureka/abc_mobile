import 'package:flutter/material.dart';

class LoadingIndicator extends StatelessWidget {
  final double size;
  final Color color;
  final String text;
  final TextStyle? textStyle;

  const LoadingIndicator({
    Key? key,
    this.size = 40.0,
    this.color = Colors.blue,
    this.text = "Loading...",
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            strokeWidth: 4.0,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        if (text.isNotEmpty) const SizedBox(height: 12),
        if (text.isNotEmpty)
          Text(text, style: textStyle ?? TextStyle(fontSize: 16, color: color)),
      ],
    );
  }
}

class FreeTag extends StatelessWidget {
  const FreeTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Text(
        'FREE',
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class FAQItem {
  final String question;
  final String answer;
  bool isExpanded;

  FAQItem({
    required this.question,
    required this.answer,
    this.isExpanded = false,
  });
}

class CustomExpansionPanelList extends StatefulWidget {
  final List<FAQItem> items;
  const CustomExpansionPanelList({super.key, required this.items});

  @override
  State<CustomExpansionPanelList> createState() =>
      _CustomExpansionPanelListState();
}

class _CustomExpansionPanelListState extends State<CustomExpansionPanelList> {
  void _toggleItem(int index) {
    setState(() {
      for (int i = 0; i < widget.items.length; i++) {
        widget.items[i].isExpanded = i == index
            ? !widget.items[i].isExpanded
            : false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.items.length,
          separatorBuilder: (context, index) =>
              const Divider(height: 0.5, color: Colors.black12),
          itemBuilder: (context, index) {
            final item = widget.items[index];
            return Container(
              decoration: BoxDecoration(color: Colors.white),
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      item.question,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    trailing: Icon(
                      item.isExpanded ? Icons.expand_less : Icons.expand_more,
                    ),
                    onTap: () => _toggleItem(index),
                  ),
                  AnimatedCrossFade(
                    crossFadeState: item.isExpanded
                        ? CrossFadeState.showFirst
                        : CrossFadeState.showSecond,
                    duration: const Duration(milliseconds: 200),
                    firstChild: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Text(
                        item.answer,
                        style: TextStyle(
                          color: Colors.black,
                          height: 1.8,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    secondChild: const SizedBox.shrink(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class WidgetExpansionTile {
  final Widget title;
  final Widget body;
  bool isExpanded;
  final Function() onTap;

  WidgetExpansionTile({
    required this.title,
    required this.body,
    required this.onTap,
    this.isExpanded = false,
  });
}

class WidgetExpansionPanelList extends StatefulWidget {
  final List<WidgetExpansionTile> items;
  const WidgetExpansionPanelList({super.key, required this.items});

  @override
  State<WidgetExpansionPanelList> createState() =>
      _WidgetExpansionPanelListState();
}

class _WidgetExpansionPanelListState extends State<WidgetExpansionPanelList> {
  void _toggleItem(int index) {
    setState(() {
      for (int i = 0; i < widget.items.length; i++) {
        widget.items[i].isExpanded = i == index
            ? !widget.items[i].isExpanded
            : false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.items.length,
          separatorBuilder: (context, index) =>
              const Divider(height: 0.5, color: Colors.black12),
          itemBuilder: (context, index) {
            final item = widget.items[index];
            return Container(
              decoration: BoxDecoration(color: Colors.white),
              child: Column(
                children: [
                  GestureDetector(
                    child: item.title,
                    onTap: () {
                      _toggleItem(index);
                      item.onTap();
                    },
                  ),
                  AnimatedCrossFade(
                    crossFadeState: item.isExpanded
                        ? CrossFadeState.showFirst
                        : CrossFadeState.showSecond,
                    duration: const Duration(milliseconds: 200),
                    firstChild: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: item.body,
                    ),
                    secondChild: const SizedBox.shrink(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
