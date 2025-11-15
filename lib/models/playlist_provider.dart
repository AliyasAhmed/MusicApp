import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:music_app/models/song.dart';

class PlaylistProvider extends ChangeNotifier {
  final List<Song> _playlist = [
    Song(
      songName: "i Can Change",
      artistName: "DOROLIE",
      albumArtImagePath: "assets/images/image2.jpg",
      // audioPath: "assets/audio/Superhero.mp3",
      audioPath: "chill.mp3",
    ),
    Song(
      songName: "Super Hero",
      artistName: "Unknown Brain",
      albumArtImagePath: "assets/images/image1.jpg",

      // audioPath: "assets/audio/chill.mp3",
      audioPath: "Superhero.mp3",
    ),
  ];

  int? _currentSongIndex;

  //todo AUDIO PLAYER STUFF

  //! Audio Player
  final AudioPlayer _audioPlayer = AudioPlayer();

  //! duration
  Duration _currentSongDuration = Duration.zero;
  Duration _totalDuration = Duration.zero;

  //! Contructor
  PlaylistProvider() {
    listenToDuration();
  }

  //! initially not playing

  bool _isplaying = false;

  //! play the song

  void play() async {
    final String path = _playlist[_currentSongIndex!].audioPath;
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('audio/$path'));

    _isplaying = true;
    notifyListeners();
  }

  //! pause current song

  void pause() async {
    await _audioPlayer.pause();
    _isplaying = false;
    notifyListeners();
  }

  //! Resume playing

  void resume() async {
    await _audioPlayer.resume();
    _isplaying = true;
    notifyListeners();
  }

  //! Pause or resume
  void pauseOrResume() async {
    if (_isplaying) {
      pause();
    } else {
      resume();
    }
  }

  //! seek to a specific position in the current song

  void seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  //! play next song

  void PlayNextSong() {
    if (_currentSongIndex != null) {
      if (_currentSongIndex! < _playlist.length - 1) {
        // GO TO the next song if its not the last song
        currentSongIndex = _currentSongIndex! + 1;
      } else {
        // if its the last song, loop back to the first song
        currentSongIndex = 0;
      }
    }
  }

  //! play previous song

  void playPreviousSong() async {
    //? if more than 2 secounds have passed, restart the current song
    if (_currentSongDuration.inSeconds > 2) {
      //? if its within first 2 second of the song, do to previous song
      seek(Duration.zero);
    } else {
      if (currentSongIndex! > 0) {
        currentSongIndex = _currentSongIndex! - 1;
      } else {
        //? if not the first song, loop back to last song
        currentSongIndex = _playlist.length - 1;
      }
    }
  }

  //! LIsten to duration

  void listenToDuration() {
    //? listen for tatal duration
    _audioPlayer.onDurationChanged.listen((newDuration) {
      _totalDuration = newDuration;
      notifyListeners();
    });
    //? listen for Current duration
    _audioPlayer.onPositionChanged.listen((newPostion) {
      _currentSongDuration = newPostion;
      notifyListeners();
    });

    //? listen for song completion
    _audioPlayer.onPlayerComplete.listen((event) {
      PlayNextSong();
    });
  }

  //! Dispose audio player

  //! Getters (to read the private values)

  List<Song> get playlist => _playlist;
  int? get currentSongIndex => _currentSongIndex;
  bool get isPlaying => _isplaying;
  Duration get currentDuration => _currentSongDuration;
  Duration get totalDuration => _totalDuration;

  //! setters (to modify the private values)

  set currentSongIndex(int? newIndex) {
    //! update current song index

    _currentSongIndex = newIndex;

    if (newIndex != null) {
      play();
    }
    notifyListeners();
  }
}
