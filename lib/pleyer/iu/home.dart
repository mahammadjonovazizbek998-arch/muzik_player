import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:proweamp/pleyer/claslar/listlar.dart';
import 'package:proweamp/pleyer/iu/royxatlariPechs.dart';
import 'AlbomlarPechs.dart';
import 'IjrochilarPechs.dart';
import 'JildlarPechs.dart';
import 'TanlanganPechs.dart';
import 'TreklarPechs.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late final player = AudioPlayer();


  @override
  Widget build(BuildContext context) {
    int indetxTopildim = Muzik_Player.indexWhere((element) =>
    element.holat == true);
    return DefaultTabController(
        length: 6, child: Scaffold(
      appBar: AppBar(title: Text("Samsung Music"),
        actions: [
          TextButton(onPressed: () {}, child: Icon(Icons.more_vert))
        ],
        bottom: TabBar(isScrollable: true, indicatorColor: Colors.transparent,
            tabs: [
              Tab(text: "Tanlangan",),
              Tab(text: "Musiqa ro'yxatlari",),
              Tab(text: "Treklar",),
              Tab(text: "Albomlar",),
              Tab(text: "Ijrochilar",),
              Tab(text: "Jildlar",)
            ]),
      ), drawer: Drawer(),
      body: TabBarView(children: [
        Tanlanganpechs(),
        Royxatlaripechs(),
        Treklarpechs(onChanged: () {
          setState(() {}); // Trek tanlanganda Home qayta chiziladi
        }),,
        Albomlarpechs(),
        Ijrochilarpechs(),
        Jildlarpechs()
      ]),
      bottomNavigationBar: (indetxTopildim != -1) ?
      DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          leading:SizedBox(
            width: 60,
            height: 60,
            child: Image.asset(
              Muzik_Player[indetxTopildim].Rasim,
              fit: BoxFit.fill,
            ),
          ),
          title: Text(Muzik_Player[indetxTopildim].qushiq_nomi),
          subtitle: Text(Muzik_Player[indetxTopildim].malif),
        ),
      ):SizedBox.shrink(),
      /*Center(
        child: ElevatedButton(
          onLongPress: ()async{
           await player.stop();
          },
          onPressed: () async {
            if(player.state==PlayerState.playing){
              await player.pause();
            }else{
              await player.play(AssetSource("musiqa/musiqa1.mp3"));
            }
setState(() {

});
            },
          child:(player.state==PlayerState.playing)?Icon(Icons.pause): Icon(Icons.not_started),
        ),
      ),*/
    )
    );
  }
}
