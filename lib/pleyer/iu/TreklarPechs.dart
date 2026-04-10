import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../claslar/listlar.dart';
import 'TreklarPecgs.dart';

class Treklarpechs extends StatefulWidget {
  const Treklarpechs({super.key});

  @override
  State<Treklarpechs> createState() => _TreklarpechsState();
}

class _TreklarpechsState extends State<Treklarpechs> {
  late TextEditingController controller;

  @override
  void initState() {
    controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mp = Provider.of<TreklarProvaydir>(context);
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 65,
          automaticallyImplyLeading: false,
          snap: true,
          floating: true,
          flexibleSpace: FlexibleSpaceBar(
            centerTitle: true,
            background: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(),
                  child: SizedBox(
                    height: 50,
                    width: 350,
                    child: Center(
                      child: TextField(
                        controller: controller,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => GestureDetector(
              onTap: () => mp.Panel(index),
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: (mp.Uiuchun(index))
                        ? Colors.blue
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: (mp.Uiuchun(index))
                        ? (mp.MusiqHolat())
                              ? Icon(Icons.pause)
                              : Icon(Icons.play_arrow)
                        : SizedBox(
                            width: 60,
                            height: 60,
                            child: Image.asset(
                              Muzik_Player[index].Rasim,
                              fit: BoxFit.fill,
                            ),
                          ),
                    title: Text(Muzik_Player[index].qushiq_nomi),
                    subtitle: Text(Muzik_Player[index].malif),
                  ),
                ),
              ),
            ),
            childCount: Muzik_Player.length,
          ),
        ),
      ],
    );
  }
}
