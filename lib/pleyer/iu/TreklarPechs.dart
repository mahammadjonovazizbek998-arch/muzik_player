import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../claslar/listlar.dart';

class Treklarpechs extends StatefulWidget {
  const Treklarpechs({super.key});

  @override
  State<Treklarpechs> createState() => _TreklarpechsState();
}

class _TreklarpechsState extends State<Treklarpechs> {
  late TextEditingController controller;
  late final player = AudioPlayer();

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
              onTap: () async {
                int indexTopildim = Muzik_Player.indexWhere(
                  (elemen) => elemen.holat == true,
                );
                if (indexTopildim != -1 && indexTopildim != index) {
                  await player.stop();
                  Muzik_Player[indexTopildim].holat = false;
                  Muzik_Player[index].holat = true;
                  await player.play(AssetSource(Muzik_Player[index].musiqa));
                } else if (indexTopildim == index) {
                  if (player.state == PlayerState.playing) {
                    await player.pause();
                  } else {
                    await player.play(AssetSource(Muzik_Player[index].musiqa));
                  }
                } else {
                  Muzik_Player[index].holat = true;
                  await player.play(AssetSource(Muzik_Player[index].musiqa));
                }
                setState(() {});
              },
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: (Muzik_Player[index].holat == true)
                        ? Colors.blue
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: (Muzik_Player[index].holat == false)
                        ? SizedBox(
                            width: 60,
                            height: 60,
                            child: Image.asset(
                              Muzik_Player[index].Rasim,
                              fit: BoxFit.fill,
                            ),
                          )
                        : (player.state == PlayerState.playing)
                        ? Icon(Icons.pause)
                        : Icon(Icons.play_arrow),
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
