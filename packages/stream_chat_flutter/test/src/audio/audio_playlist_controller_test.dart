import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:stream_chat_flutter/src/audio/audio_playlist_controller.dart';
import 'package:stream_chat_flutter/src/audio/audio_playlist_state.dart';
import 'package:stream_core_flutter/chat.dart';

class MockAudioPlayer extends Mock implements AudioPlayer {}

class FakeAudioSource extends Fake implements AudioSource {}

void main() {
  group('StreamAudioPlaylistController', () {
    late MockAudioPlayer mockPlayer;
    late StreamAudioPlaylistController controller;
    late PublishSubject<PlayerState> stateController;
    late PublishSubject<Duration> positionController;
    late PublishSubject<double> speedController;

    final fakeTrack1 = PlaylistTrack(
      title: 'test1.m4a',
      uri: Uri.file('voice_recordings/test1.m4a'),
      waveform: List.filled(50, 0.5),
      duration: const Duration(seconds: 300),
    );

    final fakeTrack2 = PlaylistTrack(
      title: 'test2.m4a',
      uri: Uri.file('voice_recordings/test2.m4a'),
      waveform: List.filled(50, 0.5),
      duration: const Duration(seconds: 900),
    );

    Future<Duration?> _setAudioSource() {
      return mockPlayer.setAudioSource(
        any(),
        initialPosition: any(named: 'initialPosition'),
      );
    }

    setUpAll(() {
      registerFallbackValue(Duration.zero);
      registerFallbackValue(FakeAudioSource());
    });

    setUp(() {
      mockPlayer = MockAudioPlayer();
      when(() => mockPlayer.dispose()).thenAnswer((_) async {});

      stateController = PublishSubject<PlayerState>();
      positionController = PublishSubject<Duration>();
      speedController = PublishSubject<double>();

      // Default mock behaviors
      when(() => mockPlayer.playerStateStream).thenAnswer((_) => stateController.stream);
      when(() => mockPlayer.positionStream).thenAnswer((_) => positionController.stream);
      when(() => mockPlayer.speedStream).thenAnswer((_) => speedController.stream);

      controller = StreamAudioPlaylistController.raw(
        player: mockPlayer,
        state: AudioPlaylistState(tracks: [fakeTrack1, fakeTrack2]),
      )..initialize();
    });

    tearDown(() {
      stateController.close();
      positionController.close();
      speedController.close();
      controller.dispose();
    });

    test('controller initializes with correct default state', () {
      expect(controller.value.tracks.length, equals(2));
      expect(controller.value.currentIndex, isNull);
      expect(controller.value.speed, equals(StreamPlaybackSpeed.x1));
      expect(controller.value.loopMode, equals(PlaylistLoopMode.off));
    });

    group('Track Navigation', () {
      test('skipToItem selects correct track', () async {
        when(_setAudioSource).thenAnswer((_) async => null);
        when(() => mockPlayer.play()).thenAnswer((_) async {});

        await controller.skipToItem(1);

        expect(controller.value.currentIndex, equals(1));
        verify(_setAudioSource).called(1);
        verify(() => mockPlayer.play()).called(1);
      });

      Future<ProgressiveAudioSource> loadedSource(Uri uri) async {
        when(_setAudioSource).thenAnswer((_) async => null);
        when(() => mockPlayer.play()).thenAnswer((_) async {});
        when(() => mockPlayer.stop()).thenAnswer((_) async {});
        await controller.updatePlaylist([PlaylistTrack(uri: uri)]);

        await controller.skipToItem(0);

        final source = verify(
          () => mockPlayer.setAudioSource(
            captureAny(),
            initialPosition: any(named: 'initialPosition'),
          ),
        ).captured.single;
        return source as ProgressiveAudioSource;
      }

      test('skipToItem asks iOS for the exact duration of an aac file', () async {
        final source = await loadedSource(Uri.parse('https://example.com/test.aac?token=1'));

        final options = source.options?.darwinAssetOptions;
        expect(options?.preferPreciseDurationAndTiming, isTrue);
      });

      test('skipToItem does not ask for the exact duration of an m4a file', () async {
        final source = await loadedSource(Uri.parse('https://example.com/test.m4a'));

        expect(source.options, isNull);
      });

      test('skipToItem keeps a playlist update that arrives while the track loads', () async {
        final loading = Completer<Duration?>();
        when(_setAudioSource).thenAnswer((_) => loading.future);
        when(() => mockPlayer.play()).thenAnswer((_) async {});

        final skipping = controller.skipToItem(0);
        await controller.updatePlaylist([
          PlaylistTrack(key: 'updated', uri: fakeTrack1.uri, duration: fakeTrack1.duration),
          fakeTrack2,
        ]);
        loading.complete(const Duration(seconds: 301));
        await skipping;

        final track = controller.value.tracks.first;
        expect(track.key, 'updated');
        expect(track.duration, const Duration(seconds: 301));
      });

      test('skipToNext cycles through tracks', () async {
        when(_setAudioSource).thenAnswer((_) async => null);
        when(() => mockPlayer.play()).thenAnswer((_) async {});

        await controller.skipToItem(0);
        await controller.skipToNext();

        expect(controller.value.currentIndex, equals(1));
        verify(_setAudioSource).called(2);
        verify(() => mockPlayer.play()).called(2);
      });

      test('skipToPrevious cycles through tracks', () async {
        when(_setAudioSource).thenAnswer((_) async => null);
        when(() => mockPlayer.play()).thenAnswer((_) async {});

        await controller.skipToItem(1);
        await controller.skipToPrevious();

        expect(controller.value.currentIndex, equals(0));
        verify(_setAudioSource).called(2);
        verify(() => mockPlayer.play()).called(2);
      });
    });

    group('Playlist Management', () {
      test('updatePlaylist replaces tracks', () async {
        when(() => mockPlayer.stop()).thenAnswer((_) async {});

        final newTracks = [
          PlaylistTrack(
            title: 'new-track.mp3',
            uri: Uri.parse('https://example.com/new-track.mp3'),
          ),
        ];

        await controller.updatePlaylist(newTracks);

        expect(controller.value.currentIndex, isNull);
        expect(controller.value.tracks, equals(newTracks));
        verify(() => mockPlayer.stop()).called(1);
      });

      test('updatePlaylist stops the player when the query names a different file', () async {
        when(() => mockPlayer.stop()).thenAnswer((_) async {});
        controller.value = controller.value.copyWith(
          currentIndex: 0,
          tracks: [
            PlaylistTrack(
              uri: Uri.parse('https://files.example.com/download?id=recording-a'),
              position: const Duration(seconds: 3),
              state: .playing,
            ),
          ],
        );

        await controller.updatePlaylist([
          PlaylistTrack(uri: Uri.parse('https://files.example.com/download?id=recording-b')),
        ]);

        verify(() => mockPlayer.stop()).called(1);
      });

      test('updatePlaylist keeps the track playing when only its URL query changes', () async {
        controller.value = controller.value.copyWith(
          currentIndex: 0,
          tracks: [
            PlaylistTrack(
              key: 'old',
              uri: Uri.parse('https://cdn.example.com/voice.m4a?Signature=a'),
              position: const Duration(seconds: 3),
              state: .playing,
            ),
          ],
        );

        await controller.updatePlaylist([
          PlaylistTrack(
            key: 'new',
            uri: Uri.parse('https://cdn.example.com/voice.m4a?Signature=b'),
          ),
        ]);

        final track = controller.value.tracks.single;
        expect(track.state, TrackState.playing);
        expect(track.position, const Duration(seconds: 3));
        expect(controller.value.currentIndex, 0);
        verifyNever(() => mockPlayer.stop());
      });

      test('updatePlaylist keeps the duration the player loaded when only the URL query changes', () async {
        controller.value = controller.value.copyWith(
          currentIndex: 0,
          tracks: [
            PlaylistTrack(
              uri: Uri.parse('https://cdn.example.com/voice.m4a?Signature=a'),
              duration: const Duration(seconds: 5),
              state: .playing,
            ),
          ],
        );

        await controller.updatePlaylist([
          PlaylistTrack(
            uri: Uri.parse('https://cdn.example.com/voice.m4a?Signature=b'),
            duration: const Duration(seconds: 4),
          ),
        ]);

        expect(controller.value.tracks.single.duration, const Duration(seconds: 5));
      });

      test('updatePlaylist takes the new key and URL when only the URL query changes', () async {
        controller.value = controller.value.copyWith(
          currentIndex: 0,
          tracks: [
            PlaylistTrack(
              key: 'old',
              uri: Uri.parse('https://cdn.example.com/voice.m4a?Signature=a'),
              state: .playing,
            ),
          ],
        );

        await controller.updatePlaylist([
          PlaylistTrack(
            key: 'new',
            uri: Uri.parse('https://cdn.example.com/voice.m4a?Signature=b'),
          ),
        ]);

        final track = controller.value.tracks.single;
        expect(track.key, 'new');
        expect(track.uri, Uri.parse('https://cdn.example.com/voice.m4a?Signature=b'));
      });

      test('setLoopMode updates playlist loop configuration', () async {
        await controller.setLoopMode(PlaylistLoopMode.all);
        expect(controller.value.loopMode, equals(PlaylistLoopMode.all));

        await controller.setLoopMode(PlaylistLoopMode.one);
        expect(controller.value.loopMode, equals(PlaylistLoopMode.one));

        await controller.setLoopMode(PlaylistLoopMode.off);
        expect(controller.value.loopMode, equals(PlaylistLoopMode.off));
      });
    });

    group('Playback Control', () {
      test('play invokes audio player', () async {
        when(() => mockPlayer.play()).thenAnswer((_) async {});

        await controller.play();

        verify(() => mockPlayer.play()).called(1);
      });

      test('pause stops playback', () async {
        when(() => mockPlayer.pause()).thenAnswer((_) async {});

        await controller.pause();

        verify(() => mockPlayer.pause()).called(1);
      });

      test('setSpeed changes playback rate', () async {
        when(() => mockPlayer.setSpeed(any())).thenAnswer((_) async {});

        const playbackSpeed = StreamPlaybackSpeed.x2;
        await controller.setSpeed(playbackSpeed);

        verify(() => mockPlayer.setSpeed(playbackSpeed.speed)).called(1);
      });
    });

    group('Stream Interactions', () {
      setUp(() {
        when(_setAudioSource).thenAnswer((_) async => null);
        when(() => mockPlayer.play()).thenAnswer((_) async {});
        when(() => mockPlayer.pause()).thenAnswer((_) async {});
        when(() => mockPlayer.seek(any())).thenAnswer((_) async {});
      });

      test('playerStateStream updates track state', () async {
        await controller.skipToItem(0);

        // Simulate track idle
        stateController.add(PlayerState(false, ProcessingState.idle));
        await Future.delayed(Duration.zero);
        expect(controller.value.tracks[0].state, equals(TrackState.idle));

        // Simulate track loading
        stateController.add(PlayerState(false, ProcessingState.loading));
        await Future.delayed(Duration.zero);
        expect(controller.value.tracks[0].state, equals(TrackState.loading));

        // Simulate track paused
        stateController.add(PlayerState(false, ProcessingState.ready));
        await Future.delayed(Duration.zero);
        expect(controller.value.tracks[0].state, equals(TrackState.paused));

        // Simulate track playing
        stateController.add(PlayerState(true, ProcessingState.ready));
        await Future.delayed(Duration.zero);
        expect(controller.value.tracks[0].state, equals(TrackState.playing));
      });

      test('positionStream updates track position', () async {
        await controller.skipToItem(0);

        const testPosition = Duration(seconds: 30);
        positionController.add(testPosition);
        await Future.delayed(Duration.zero);

        expect(controller.value.tracks[0].position, equals(testPosition));
      });

      test('speedStream updates playback speed', () async {
        speedController.add(2);
        await Future.delayed(Duration.zero);
        expect(controller.value.speed, equals(StreamPlaybackSpeed.x2));

        speedController.add(0.5);
        await Future.delayed(Duration.zero);
        expect(controller.value.speed, equals(StreamPlaybackSpeed.x0_5));

        speedController.add(1);
        await Future.delayed(Duration.zero);
        expect(controller.value.speed, equals(StreamPlaybackSpeed.x1));
      });

      test('track completes and auto-advances', () async {
        await controller.skipToItem(0);

        // Simulate track completion
        stateController.add(PlayerState(true, ProcessingState.completed));
        await Future.delayed(Duration.zero);

        // Verify auto-advance occurs
        expect(controller.value.currentIndex, equals(1));
      });
    });
  });
}
