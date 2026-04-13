import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:proweamp/pleyer/claslar/listlar.dart';

class TreklarProvaydir extends ChangeNotifier {
  int indexTopildim = -1;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;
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
    player.onDurationChanged.listen((newDuration) {
      duration = newDuration;
      notifyListeners();
    });
    player.onPositionChanged.listen((newPosition) {
      position = newPosition;
      notifyListeners();
    });
    player.onPlayerComplete.listen((event) {
      Skip_next();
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
  String vaqtniFormatlash(Duration duration) {
    String ikkiRaqam(int n) => n.toString().padLeft(2, '0');
    final soat = ikkiRaqam(duration.inHours);
    final minut = ikkiRaqam(duration.inMinutes.remainder(60));
    final sekund = ikkiRaqam(duration.inSeconds.remainder(60));
    if (duration.inHours > 0) {
      return "$soat:$minut:$sekund";
    } else {
      return "$minut:$sekund";
    }
  }
  void onChangeEnd(double Nevvalue) async{
    final destination = Duration(seconds:Nevvalue .toInt());
    if(duration > destination){
      await player.seek(destination);
    }else{
      Skip_next();
    }
  }
}
