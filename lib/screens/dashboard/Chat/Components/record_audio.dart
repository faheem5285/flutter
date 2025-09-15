import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/utills/showMessages.dart';
import 'package:uuid/uuid.dart';

class RecordingScreen extends StatefulWidget {
  const RecordingScreen(
      {super.key,
      required this.onStart,
      required this.onStop,
      this.isShowContainer = false,
      required this.onDelete,
      required this.sendNow});

  final bool? isShowContainer;
  final Function() onStart;
  final Function(String? audioPath) onStop;
  final Function(String? audioPath) onDelete;
  final Function(bool? audioPath) sendNow;

  @override
  _RecordingScreenState createState() => _RecordingScreenState();
}

class _RecordingScreenState extends State<RecordingScreen> {
  late Record audioRecord;
  late AudioPlayer audioPlayer;
  bool isRecording = false;
  String audioPath = "";
  var uuid = Uuid();

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    audioRecord = Record();
  }

  @override
  void dispose() {
    super.dispose();
    audioRecord.dispose();
    audioPlayer.dispose();
  }

  bool playing = false;

  Future<void> startRecording() async {
    try {
      print("START RECODING+++++++++++++++++++++++++++++++++++++++++++++++++");

      if (await audioRecord.hasPermission()) {
        await audioRecord.start();
        setState(() {
          isRecording = true;
        });
      } else {
        ShowMessage.toast('AudioRecord Permission not granted');
      }
    } catch (e, stackTrace) {
      print(
          "START RECODING error+++++++++++++++++++++${e}++++++++++${stackTrace}+++++++++++++++++");
    }
  }

  Future<void> stopRecording() async {
    try {
      String? path = await audioRecord.stop();
      print(
          "STOP RECODING+++++++++++++++++++++++++++++++++++++++++++++++++:${path}");
      setState(() {
        recoding_now = false;
        isRecording = false;
        audioPath = path!;
      });
      widget.onStop(audioPath);
    } catch (e) {
      print(
          "STOP RECODING error+++++++++++++++++++++${e}+++++++++++++++++++++++++++");
    }
  }

  Future<void> playRecording() async {
    try {
      playing = true;
      setState(() {});

      print("AUDIO PLAYING+++++++++++++++++++++++++++++++++++++++++++++++++");
      Source urlSource = UrlSource(audioPath);
      await audioPlayer.play(urlSource);
      // Add an event listener to be notified when the audio playback completes
      audioPlayer.onPlayerStateChanged.listen((PlayerState state) {
        if (state == PlayerState.completed) {
          playing = false;

          print(
              "AUDIO PLAYING ENDED+++++++++++++++++++++++++++++++++++++++++++++++++");
          setState(() {});
        }
      });
    } catch (e) {
      print(
          "AUDIO PLAYING error++++++++++++++++++++++++${e}+++++++++++++++++++++++++");
    }
  }

  Future<void> pauseRecording() async {
    try {
      playing = false;

      print("AUDIO PAUSED+++++++++++++++++++++++++++++++++++++++++++++++++");

      await audioPlayer.pause();
      setState(() {});
      //print('Hive Playing Recording ${voiceRecordingsBox.values.cast<String>().toList().toString()}');
    } catch (e) {
      print(
          "AUDIO PAUSED error++++++++++++++++++++++++${e}+++++++++++++++++++++++++");
    }
  }

  Future<void> deleteRecording() async {
    if (audioPath.isNotEmpty) {
      try {
        await audioRecord.stop();
        recoding_now = true;
        File file = File(audioPath);
        if (file.existsSync()) {
          file.deleteSync();
          const snackBar = SnackBar(
            content: Text('Recoding deleted'),
          );
          print(
              "FILE DELETED+++++++++++++++++++++++++++++++++++++++++++++++++");
        }
      } catch (e) {
        print(
            "FILE NOT DELETED errror++++++++++++++++${e}+++++++++++++++++++++++++++++++++");
      }

      setState(() {
        audioPath = "";
      });
      widget.onDelete(audioPath);
    }
  }

  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
            widget.isShowContainer!
                ? Expanded(
                    child: Container(
                        height: appSize.height * 0.07,
                        // width: appSize.width,
                        margin: EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 10,
                            ),
                            Icon(
                              Icons.mic,
                              color: Resource.colors.themeColor,
                              size: 25,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            MyText(
                              text: "Record voice note",

                              textcolor: Resource.colors.blackColor,
                              fontSize: appSize.width * 0.037,
                              textAlign: TextAlign.left,
                            )
                          ],
                        )),
                  )
                : const SizedBox(),
            recoding_now
                ? !isRecording
                    ? Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Resource.colors.themeColor,
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.mic,
                            color: Colors.white,
                            size: 30,
                          ),
                          onPressed: () {
                            widget.onStart();
                            startRecording();
                          },
                        ),
                      )
                    : InkWell(
                        onTap: stopRecording,
                        child: Container(
                          width: 20,
                          height: 20,
                          margin: EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.red),
                        ),
                      )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: !playing
                            ? Icon(Icons.play_circle,
                                color: Colors.green, size: 30)
                            : Icon(Icons.pause_circle,
                                color: Colors.green, size: 30),
                        onPressed: !playing ? playRecording : pauseRecording,
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete,
                            color: Colors.red, size: 30),
                        onPressed: deleteRecording,
                      ),
                      widget.isShowContainer!
                          ? SizedBox()
                          : IconButton(
                              icon: const Icon(Icons.send,
                                  color: Colors.red, size: 30),
                              onPressed: () async {
                                await audioRecord.stop();
                                setState(() {
                                  audioPath = "";
                                });
                                recoding_now = true;
                                widget.sendNow(true);
                              },
                            ),
                    ],
                  )
          ],
        ),
      ],
    );
  }

  bool recoding_now = true;
}
