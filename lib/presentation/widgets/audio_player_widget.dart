import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../../core/constants/app_strings.dart';

class AudioPlayerWidget extends StatefulWidget {
  final String audioUrl;
  const AudioPlayerWidget({super.key, required this.audioUrl});

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  late final AudioPlayer _player;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _init();
  }

  Future<void> _init() async {
    setState(() => _loading = true);
    try {
      final file = await DefaultCacheManager().getSingleFile(widget.audioUrl);
      await _player.setFilePath(file.path);
    } catch (e) {
      try {
        await _player.setUrl(widget.audioUrl);
      } catch (_) {}
    }
    _duration = _player.duration ?? Duration.zero;
    _player.positionStream.listen((p) {
      setState(() => _position = p);
    });
    _player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        setState(() {
          _player.seek(Duration.zero);
          _player.stop();
        });
      }
    });
    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  String _format(Duration d) {
    final mm = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueAccent.shade100, Colors.blueAccent.shade200],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title Row
            const Row(
              children: [
                Icon(Icons.headphones, color: Colors.white, size: 22),
                SizedBox(width: 8),
                Text(
                  AppStrings.audioGuide,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (_loading)
              const LinearProgressIndicator(
                color: Colors.white,
                backgroundColor: Colors.white24,
              )
            else
              Column(
                children: [
                  Row(
                    children: [
                      // Play / Pause Button
                      StreamBuilder<PlayerState>(
                        stream: _player.playerStateStream,
                        builder: (context, snapshot) {
                          final playing = snapshot.data?.playing ?? false;
                          return InkWell(
                            borderRadius: BorderRadius.circular(50),
                            onTap: () async {
                              if (playing) {
                                await _player.pause();
                              } else {
                                await _player.play();
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Icon(
                                playing ? Icons.pause : Icons.play_arrow,
                                size: 28,
                                color: Colors.blueAccent,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 14),

                      // Slider + Time
                      Expanded(
                        child: Column(
                          children: [
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: Colors.white,
                                inactiveTrackColor: Colors.white38,
                                thumbColor: Colors.white,
                                trackHeight: 3,
                                thumbShape: const RoundSliderThumbShape(
                                    enabledThumbRadius: 6),
                              ),
                              child: Slider(
                                value: _position.inMilliseconds
                                    .toDouble()
                                    .clamp(
                                        0,
                                        _duration.inMilliseconds.toDouble() <= 0
                                            ? 1
                                            : _duration.inMilliseconds
                                                .toDouble()),
                                min: 0,
                                max: _duration.inMilliseconds.toDouble() <= 0
                                    ? 1
                                    : _duration.inMilliseconds.toDouble(),
                                onChanged: (v) async {
                                  await _player
                                      .seek(Duration(milliseconds: v.toInt()));
                                },
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(_format(_position),
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.white)),
                                Text(_format(_duration),
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.white)),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
