import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:proweamp/pleyer/claslar/listlar.dart';

class TreklarProvaydir extends ChangeNotifier {
  int indexTopildim = -1;

  int tanlanganTrek() {
    int index = Muzik_Player.indexWhere((element) => element.holat == true);
    if (indexTopildim != index) {
      indexTopildim = index;
    }
    notifyListeners();
    return indexTopildim;
  }

  late final player = AudioPlayer();

  void Panel(int index) async {
    if (tanlanganTrek() != -1 && tanlanganTrek()!= index) {
      await player.stop();
      Muzik_Player[tanlanganTrek()].holat = false;
      Muzik_Player[index].holat = true;
      await player.play(AssetSource(Muzik_Player[index].musiqa));
    } else if (tanlanganTrek() == index) {
      if (player.state == PlayerState.playing) {
        await player.pause();
      } else {
        await player.play(AssetSource(Muzik_Player[index].musiqa));
      }
    } else {
      Muzik_Player[index].holat = true;
      await player.play(AssetSource(Muzik_Player[index].musiqa));
    }
    notifyListeners();
  }

  bool MusiqHolat() {
    if (player.state == PlayerState.playing) {
      return true;
    } else {
      return false;
    }
  }

  bool Uiuchun(int index) {
    if (Muzik_Player[index].holat == true) {
      return true;
    } else {
      return false;
    }
  }
}
