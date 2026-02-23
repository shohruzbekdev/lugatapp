import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  final List<String> royxat;
  final Function? onUpdate;
  final Function? newRoyxat;
  const Quiz({super.key, required this.royxat, this.onUpdate, this.newRoyxat});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  @override
  Widget build(BuildContext context) {
    return widget.royxat.isEmpty
        ? Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("\\(o_o)/", style: TextStyle(fontSize: 100)),
                Opacity(
                  opacity: .8,
                  child: Text("Ro'yxat bo'sh", style: TextStyle(fontSize: 16)),
                ),
                SizedBox(height: 20),
                OutlinedButton(
                  onPressed: () {
                    widget.newRoyxat!();
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [Icon(Icons.add_rounded), Text("Yangi ro'yxat")],
                  ),
                ),
              ],
            ),
          )
        : ScrollConfiguration(
            behavior: ScrollConfiguration.of(
              context,
            ).copyWith(scrollbars: false),
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      spacing: 4,
                      children: List.generate(widget.royxat.length, (index) {
                        return Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {},
                            onLongPress: () {
                              TextEditingController nameController =
                                  TextEditingController();
                              nameController.text = widget.royxat[index];
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: Text("Yangi ro'yxat"),
                                    content: TextField(
                                      controller: nameController,
                                      decoration: InputDecoration(
                                        hint: Opacity(
                                          opacity: .7,
                                          child: Text("Ro'yxat nomi"),
                                        ),
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: Text("Bekor qilish"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          widget.onUpdate!(
                                            true,
                                            index,
                                            nameController.text,
                                          );
                                          Navigator.pop(context);
                                        },
                                        child: Text("O'chirish"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          if (nameController.text.isEmpty)
                                            return;
                                          widget.onUpdate!(
                                            false,
                                            index,
                                            nameController.text,
                                          );
                                          Navigator.pop(context);
                                        },
                                        child: Text("O'zgartirish"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 8,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(widget.royxat[index]),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.play_arrow_rounded),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
                SizedBox(height: 80),
              ],
            ),
          );
  }
}
