import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:proweamp/pleyer/claslar/listlar.dart';

import 'TreklarPecgs.dart';

class Panel_Kartgan_Holati extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final mp = Provider.of<TreklarProvaydir>(context);
    return Container(
      margin: EdgeInsets.only(top: 25),
      height: MediaQuery.of(context).size.height * 0.96,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .start,
            children: [
              //Icons.wifi_protected_setup
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.expand_more, size: 40),
              ),
              SizedBox(width: 130),
              IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {},
                icon: Icon(Icons.wifi_protected_setup, size: 25),
                constraints: BoxConstraints(),
              ),
              IconButton(
                padding: EdgeInsets.all(2),
                constraints: BoxConstraints(),
                onPressed: () {},
                icon: Icon(Icons.volume_up, size: 25),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
                onPressed: () {},
                icon: Icon(Icons.bar_chart, size: 25),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
                onPressed: () {},
                icon: Icon(Icons.more_vert, size: 25),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.16),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.7,
            height: MediaQuery.of(context).size.height * 0.3,
            child: Card(
              elevation: 30,
              shadowColor: Colors.black,
              child: Image.asset(
                Muzik_Player[mp.tanlanganTrek()].Rasim,
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.19),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,

                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 4,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 4,
                    ),
                    activeTrackColor: Colors.blueAccent,
                    inactiveTrackColor: Colors.black12,
                    thumbColor: Colors.blueAccent,
                  ),
                  child: Slider(

                    min: 0,
                    max: mp.duration.inSeconds.toDouble(),
                    value: mp.position.inSeconds.toDouble(),
                    onChanged: (double Nevvalue) {
                      mp.position=Duration(seconds: Nevvalue.toInt());
                    },
                    onChangeEnd:(double Nevvalue)=>mp.onChangeEnd(Nevvalue)
                  ),
                ),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        (mp.vaqtniFormatlash(mp.position)).toString(),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        (mp.vaqtniFormatlash(mp.duration)).toString(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    mp.skip_previous();
                  },
                  child: Icon(Icons.skip_previous, size: 45),
                ),
                GestureDetector(
                  onTap: () {
                    mp.Play_arrow();
                  },
                  child: (mp.MusiqHolat())
                      ? Icon(Icons.pause, size: 45)
                      : Icon(Icons.play_arrow, size: 45),
                ),
                GestureDetector(
                  onTap: () {
                    mp.Skip_next();
                  },
                  child: Icon(Icons.skip_next, size: 45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
