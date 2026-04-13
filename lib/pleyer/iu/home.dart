import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:proweamp/pleyer/claslar/listlar.dart';
import 'package:proweamp/pleyer/iu/royxatlariPechs.dart';
import 'AlbomlarPechs.dart';
import 'IjrochilarPechs.dart';
import 'JildlarPechs.dart';
import 'Panel_holati.dart';
import 'TanlanganPechs.dart';
import 'TreklarPecgs.dart';
import 'TreklarPechs.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  void Panel_Holati(BuildContext context) {
    showModalBottomSheet(context: context,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(20))),
        isScrollControlled: true,
        enableDrag: true,
        builder: (BuildContext context){
      return Panel_Kartgan_Holati();
        });
  }

  @override
  Widget build(BuildContext context) {
    final mp = Provider.of<TreklarProvaydir>(context);
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Samsung Music"),
          actions: [TextButton(onPressed: () {}, child: Icon(Icons.more_vert))],
          bottom: TabBar(
            isScrollable: true,
            indicatorColor: Colors.transparent,
            tabs: [
              Tab(text: "Tanlangan"),
              Tab(text: "Musiqa ro'yxatlari"),
              Tab(text: "Treklar"),
              Tab(text: "Albomlar"),
              Tab(text: "Ijrochilar"),
              Tab(text: "Jildlar"),
            ],
          ),
        ),
        drawer: Drawer(),
        body: TabBarView(
          children: [
            Tanlanganpechs(),
            Royxatlaripechs(),
            Treklarpechs(),
            Albomlarpechs(),
            Ijrochilarpechs(),
            Jildlarpechs(),
          ],
        ),
        bottomNavigationBar: (mp.tanlanganTrek() != -1)
            ? GestureDetector(
          onTap: () => Panel_Holati(context),
          child: Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(25),
            ),
            child: ListTile(
              leading: SizedBox(
                width: 40,
                height: 40,
                child: Image.asset(
                  Muzik_Player[mp.tanlanganTrek()].Rasim,
                  fit: BoxFit.fill,
                ),
              ),
              title: Text(
                maxLines: 1,
                Muzik_Player[mp.tanlanganTrek()].qushiq_nomi,
              ),
              subtitle: Text(
                maxLines: 1,
                Muzik_Player[mp.tanlanganTrek()].malif,
              ),
              trailing: SizedBox(
                height: 40,
                width: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        mp.skip_previous();
                      },
                      child: Icon(Icons.skip_previous, size: 30),
                    ),
                    GestureDetector(
                      onTap: () {
                        mp.Play_arrow();
                      },
                      child: (mp.MusiqHolat())
                          ? Icon(Icons.pause, size: 30)
                          : Icon(Icons.play_arrow, size: 30),
                    ),
                    GestureDetector(
                      onTap: () {
                        mp.Skip_next();
                      },
                      child: Icon(Icons.skip_next, size: 30),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
            : SizedBox.shrink(),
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
      ),
    );
  }
}
