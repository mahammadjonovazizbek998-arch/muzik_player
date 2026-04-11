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
    return indexTopildim;
  }

  late final player = AudioPlayer();

  void Panel(int index) async {
    if (tanlanganTrek() != -1 && tanlanganTrek() != index) {
      await player.stop();
      Muzik_Player[tanlanganTrek()].holat = false;
      Muzik_Player[index].holat = true;
      await player.play(AssetSource(Muzik_Player[index].musiqa));
    } else if (tanlanganTrek() == index) {
      await Play_arrow();
    } else {
      Muzik_Player[index].holat = true;
      await player.play(AssetSource(Muzik_Player[index].musiqa));
    }
    notifyListeners();
  }

  TreklarProvaydir() {
    player.onPlayerStateChanged.listen((state) {
      notifyListeners();
    });
  }
  bool MusiqHolat() {
    return player.state == PlayerState.playing;
  }

  bool Uiuchun(int index) {
    if (Muzik_Player[index].holat == true) {
      return true;
    } else {
      return false;
    }
  }

  void skip_previous() async {
    int index = tanlanganTrek();
    if (tanlanganTrek() > 0) {
      await player.stop();
      Muzik_Player[tanlanganTrek()].holat = false;
      Muzik_Player[index - 1].holat = true;
      player.play(AssetSource(Muzik_Player[index - 1].musiqa));
    } else {
      await player.seek(Duration.zero);
      await player.resume();
    }
    notifyListeners();
  }

  void Skip_next() async {
    int index = tanlanganTrek();
    if (tanlanganTrek() < Muzik_Player.length-1) {
      await player.stop();
      Muzik_Player[index].holat = false;
      Muzik_Player[index + 1].holat = true;
      player.play(AssetSource(Muzik_Player[index + 1].musiqa));
    } else {
      Muzik_Player[index].holat = false;
      Muzik_Player[0].holat = true;
      player.play(AssetSource(Muzik_Player[0].musiqa));
    }
    notifyListeners();
  }

  Future<void> Play_arrow() async {
    if (player.state == PlayerState.playing) {
      await player.pause();
    } else {
      await player.play(AssetSource(Muzik_Player[tanlanganTrek()].musiqa));
    }
    notifyListeners();
  }
}
