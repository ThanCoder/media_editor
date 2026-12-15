import 'package:media_editor/core/models/command_template.dart';

final buildinCommandTemplates = <CommandTemplate>[
  // Input
  .new(
    title: 'Input',
    commands: [
      .input(
        title: 'Input Media File',
        source: '',
        desc: 'Select an input media file.',
        example: 'ffmpeg -i input.mp4 output.mp4',
      ),
    ],
  ),

  // Output
  .new(
    title: 'Output',
    commands: [
      .output(
        title: 'Output File',
        source: '',
        desc: 'Set output file path.',
        example: 'ffmpeg -i input.mp4 output.mp4',
        note: 'Existing output files may be overwritten.',
      ),
    ],
  ),
  // custom command
  .new(
    title: 'Custom Commands',
    commands: [
      .custom(
        args: '-h',
        desc: 'Set Custom Commands',
        note: 'Custom Commands',
        example: 'ffmpeg -i input.mp4 [your custom commands] output.mp4',
      ),
    ],
  ),

  // Video to Audio
  .new(
    title: 'Video to Audio',
    commands: [
      .custom(
        title: 'Video to MP3',
        args: '-vn -c:a libmp3lame -q:a 2',
        desc: 'Extract audio and convert to MP3.',
        example: 'ffmpeg -i input.mp4 -vn -c:a libmp3lame -q:a 2 output.mp3',
        note: 'Uses VBR quality level 2 for high-quality MP3.',
      ),
      .custom(
        title: 'Video to M4A',
        args: '-vn -c:a aac -b:a 192k',
        desc: 'Extract audio and convert to M4A.',
        example: 'ffmpeg -i input.mp4 -vn -c:a aac -b:a 192k output.m4a',
      ),
      .custom(
        title: 'Video to AAC',
        args: '-vn -c:a aac -b:a 192k -f adts',
        desc: 'Extract audio and convert to AAC.',
        example:
            'ffmpeg -i input.mp4 -vn -c:a aac -b:a 192k -f adts output.aac',
        note: 'Uses ADTS container. Use .aac extension.',
      ),
      .custom(
        title: 'Video to WAV',
        args: '-vn -c:a pcm_s16le',
        desc: 'Extract audio and convert to uncompressed WAV.',
        example: 'ffmpeg -i input.mp4 -vn -c:a pcm_s16le output.wav',
      ),
      .custom(
        title: 'Video to FLAC',
        args: '-vn -c:a flac',
        desc: 'Extract audio and convert to lossless FLAC.',
        example: 'ffmpeg -i input.mp4 -vn -c:a flac output.flac',
      ),
      .custom(
        title: 'Video to OGG',
        args: '-vn -c:a libvorbis -q:a 5',
        desc: 'Extract audio and convert to OGG.',
        example: 'ffmpeg -i input.mp4 -vn -c:a libvorbis -q:a 5 output.ogg',
      ),
      .custom(
        title: 'Video to Opus',
        args: '-vn -c:a libopus -b:a 128k',
        desc: 'Extract audio and convert to Opus.',
        example: 'ffmpeg -i input.mp4 -vn -c:a libopus -b:a 128k output.opus',
      ),
    ],
  ),

  // Audio Cutter
  .new(
    title: 'Audio Cutter',
    commands: [
      .custom(
        title: 'MP3 Cutter',
        args: '-ss 00:00:10 -to 00:00:30 -vn -c:a libmp3lame -q:a 2',
        desc: 'Cut audio from 10 to 30 seconds.',
        example: 'ffmpeg -i input.mp3 -ss 00:00:10 -to 00:00:30 -vn -c:a libmp3lame -q:a 2 output.mp3',
      ),
      .custom(
        title: 'Fast Audio Cut',
        args: '-ss 00:00:10 -to 00:00:30 -c copy',
        desc: 'Cut audio without re-encoding.',
        example:
            'ffmpeg -i input.mp3 -ss 00:00:10 -to 00:00:30 -c copy output.mp3',
        note: 'Fast but may not be sample-accurate.',
      ),
      .custom(
        title: 'Audio Fade In',
        args: '-af "afade=t=in:st=0:d=3"',
        desc: 'Gradually increase audio volume.',
        example: 'ffmpeg -i input.mp3 -af "afade=t=in:st=0:d=3" output.mp3',
      ),
      .custom(
        title: 'Audio Fade Out',
        args: '-af "afade=t=out:st=30:d=3"',
        desc: 'Gradually decrease audio volume.',
        example: 'ffmpeg -i input.mp3 -af "afade=t=out:st=30:d=3" output.mp3',
        note: 'Change the fade start time according to audio duration.',
      ),
    ],
  ),

  // Audio Channel
  .new(
    title: 'Audio Channel',
    commands: [
      .custom(
        title: 'Left Channel to Stereo',
        args: '-af "pan=stereo|c0=c0|c1=c0" -ac 2',
        desc: 'Copy left channel to both speakers.',
        example:
            'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -ac 2 output.mp4',
      ),
      .custom(
        title: 'Right Channel to Stereo',
        args: '-af "pan=stereo|c0=c1|c1=c1" -ac 2',
        desc: 'Copy right channel to both speakers.',
        example:
            'ffmpeg -i input.mp4 -af "pan=stereo|c0=c1|c1=c1" -ac 2 output.mp4',
      ),
      .custom(
        title: 'Stereo to Mono',
        args: '-ac 1',
        desc: 'Mix stereo audio into one channel.',
        example: 'ffmpeg -i input.mp4 -ac 1 output.mp4',
      ),
      .custom(
        title: 'Mono to Stereo',
        args: '-ac 2',
        desc: 'Duplicate mono audio into two channels.',
        example: 'ffmpeg -i input.mp4 -ac 2 output.mp4',
      ),
      .custom(
        title: 'Swap Audio Channels',
        args: '-af "pan=stereo|c0=c1|c1=c0"',
        desc: 'Swap left and right channels.',
        example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c1|c1=c0" output.mp4',
        note: 'Requires stereo input.',
      ),
    ],
  ),

  // Audio Settings
  .new(
    title: 'Audio Settings',
    commands: [
      .custom(
        title: 'Increase Volume',
        args: '-af "volume=2.0"',
        desc: 'Increase volume by 2x.',
        example: 'ffmpeg -i input.mp3 -af "volume=2.0" output.mp3',
      ),
      .custom(
        title: 'Decrease Volume',
        args: '-af "volume=0.5"',
        desc: 'Decrease volume by 50%.',
        example: 'ffmpeg -i input.mp3 -af "volume=0.5" output.mp3',
      ),
      .custom(
        title: 'Normalize Audio',
        args: '-af loudnorm',
        desc: 'Normalize audio loudness.',
        example: 'ffmpeg -i input.mp3 -af loudnorm output.mp3',
        note: 'For precise loudness targeting, use loudnorm with explicit target values.',
      ),
      .custom(
        title: 'MP3 320kbps',
        args: '-vn -c:a libmp3lame -b:a 320k',
        desc: 'Encode MP3 at 320kbps.',
        example: 'ffmpeg -i input.mp4 -vn -c:a libmp3lame -b:a 320k output.mp3',
      ),
      .custom(
        title: 'MP3 192kbps',
        args: '-vn -c:a libmp3lame -b:a 192k',
        desc: 'Encode MP3 at 192kbps.',
        example: 'ffmpeg -i input.mp4 -vn -c:a libmp3lame -b:a 192k output.mp3',
      ),
      .custom(
        title: 'MP3 128kbps',
        args: '-vn -c:a libmp3lame -b:a 128k',
        desc: 'Encode MP3 at 128kbps.',
        example: 'ffmpeg -i input.mp4 -vn -c:a libmp3lame -b:a 128k output.mp3',
      ),
      .custom(
        title: 'Audio 44.1kHz',
        args: '-ar 44100',
        desc: 'Set audio sample rate to 44.1kHz.',
        example: 'ffmpeg -i input.mp3 -ar 44100 output.mp3',
      ),
      .custom(
        title: 'Audio 48kHz',
        args: '-ar 48000',
        desc: 'Set audio sample rate to 48kHz.',
        example: 'ffmpeg -i input.mp3 -ar 48000 output.mp3',
      ),
    ],
  ),

  // Video Conversion
  .new(
    title: 'Video Conversion',
    commands: [
      .custom(
        title: 'Convert to MP4 (H.264)',
        args: '-c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k',
        desc: 'Convert video to MP4 using H.264.',
        example: 'ffmpeg -i input.mkv -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k output.mp4',
      ),
      .custom(
        title: 'Convert to MKV',
        args: '-c:v libx264 -c:a aac',
        desc: 'Convert video to MKV.',
        example: 'ffmpeg -i input.mp4 -c:v libx264 -c:a aac output.mkv',
      ),
      .custom(
        title: 'Convert to WebM',
        args: '-c:v libvpx-vp9 -crf 30 -b:v 0 -c:a libopus',
        desc: 'Convert video to WebM using VP9.',
        example: 'ffmpeg -i input.mp4 -c:v libvpx-vp9 -crf 30 -b:v 0 -c:a libopus output.webm',
      ),
      .custom(
        title: 'Convert to MOV',
        args: '-c:v libx264 -c:a aac',
        desc: 'Convert video to MOV.',
        example: 'ffmpeg -i input.mp4 -c:v libx264 -c:a aac output.mov',
      ),
      .custom(
        title: 'Convert to AVI',
        args: '-c:v mpeg4 -q:v 5 -c:a libmp3lame',
        desc: 'Convert video to AVI.',
        example:
            'ffmpeg -i input.mp4 -c:v mpeg4 -q:v 5 -c:a libmp3lame output.avi',
      ),
      .custom(
        title: 'Remux to MP4',
        args: '-c copy',
        desc: 'Change container without re-encoding.',
        example: 'ffmpeg -i input.mkv -c copy output.mp4',
        note: 'Only works when the input codecs are supported by MP4.',
      ),
    ],
  ),

  // Video Compression
  .new(
    title: 'Video Compression',
    commands: [
      .custom(
        title: 'H.264 High Quality',
        args: '-c:v libx264 -crf 18 -preset medium -c:a copy',
        desc: 'High quality H.264 compression.',
        example: 'ffmpeg -i input.mp4 -c:v libx264 -crf 18 -preset medium -c:a copy output.mp4',
      ),
      .custom(
        title: 'H.264 Balanced',
        args: '-c:v libx264 -crf 23 -preset medium -c:a aac -b:a 128k',
        desc: 'Balance quality and file size.',
        example: 'ffmpeg -i input.mp4 -c:v libx264 -crf 23 -preset medium -c:a aac -b:a 128k output.mp4',
      ),
      .custom(
        title: 'H.264 Small Size',
        args: '-c:v libx264 -crf 28 -preset slow -c:a aac -b:a 96k',
        desc: 'Reduce file size.',
        example: 'ffmpeg -i input.mp4 -c:v libx264 -crf 28 -preset slow -c:a aac -b:a 96k output.mp4',
      ),
      .custom(
        title: 'H.265 / HEVC',
        args: '-c:v libx265 -crf 28 -preset medium -c:a aac',
        desc: 'Compress video using H.265.',
        example: 'ffmpeg -i input.mp4 -c:v libx265 -crf 28 -preset medium -c:a aac output.mp4',
        note: 'Requires libx265 encoder. Playback compatibility may vary.',
      ),
      .custom(
        title: 'Fast Compression',
        args: '-c:v libx264 -preset ultrafast -crf 28 -c:a aac',
        desc: 'Prioritize encoding speed.',
        example: 'ffmpeg -i input.mp4 -c:v libx264 -preset ultrafast -crf 28 -c:a aac output.mp4',
        note: 'Faster encoding generally produces larger files.',
      ),
    ],
  ),

  // Video Resolution
  .new(
    title: 'Video Resolution',
    commands: [
      .custom(
        title: '4K (2160p)',
        args: '-vf "scale=-2:2160"',
        desc: 'Resize video to 2160 pixels high.',
        example: 'ffmpeg -i input.mp4 -vf "scale=-2:2160" output.mp4',
      ),
      .custom(
        title: 'Full HD (1080p)',
        args: '-vf "scale=-2:1080"',
        desc: 'Resize video to 1080p.',
        example: 'ffmpeg -i input.mp4 -vf "scale=-2:1080" output.mp4',
      ),
      .custom(
        title: 'HD (720p)',
        args: '-vf "scale=-2:720"',
        desc: 'Resize video to 720p.',
        example: 'ffmpeg -i input.mp4 -vf "scale=-2:720" output.mp4',
      ),
      .custom(
        title: 'SD (480p)',
        args: '-vf "scale=-2:480"',
        desc: 'Resize video to 480p.',
        example: 'ffmpeg -i input.mp4 -vf "scale=-2:480" output.mp4',
      ),
      .custom(
        title: '360p',
        args: '-vf "scale=-2:360"',
        desc: 'Resize video to 360p.',
        example: 'ffmpeg -i input.mp4 -vf "scale=-2:360" output.mp4',
      ),
      .custom(
        title: 'Custom 1280x720',
        args: '-vf "scale=1280:720"',
        desc: 'Resize to 1280x720.',
        example: 'ffmpeg -i input.mp4 -vf "scale=1280:720" output.mp4',
        note: 'May change the original aspect ratio.',
      ),
    ],
  ),

  // Video Frame Rate
  .new(
    title: 'Video Frame Rate',
    commands: [
      .custom(
        title: '24 FPS',
        args: '-r 24',
        desc: 'Set output frame rate to 24 FPS.',
        example: 'ffmpeg -i input.mp4 -r 24 output.mp4',
      ),
      .custom(
        title: '30 FPS',
        args: '-r 30',
        desc: 'Set output frame rate to 30 FPS.',
        example: 'ffmpeg -i input.mp4 -r 30 output.mp4',
      ),
      .custom(
        title: '60 FPS',
        args: '-r 60',
        desc: 'Set output frame rate to 60 FPS.',
        example: 'ffmpeg -i input.mp4 -r 60 output.mp4',
      ),
      .custom(
        title: '120 FPS',
        args: '-r 120',
        desc: 'Set output frame rate to 120 FPS.',
        example: 'ffmpeg -i input.mp4 -r 120 output.mp4',
        note:
            'Output may duplicate frames if the source has a lower frame rate.',
      ),
    ],
  ),

  // Video Editing
  .new(
    title: 'Video Editing',
    commands: [
      .custom(
        title: 'Video Cutter',
        args: '-ss 00:00:10 -to 00:00:30 -c:v libx264 -c:a aac',
        desc: 'Cut video from 10 to 30 seconds.',
        example: 'ffmpeg -i input.mp4 -ss 00:00:10 -to 00:00:30 -c:v libx264 -c:a aac output.mp4',
      ),
      .custom(
        title: 'Fast Video Cut',
        args: '-ss 00:00:10 -to 00:00:30 -c copy',
        desc: 'Cut video without re-encoding.',
        example:
            'ffmpeg -i input.mp4 -ss 00:00:10 -to 00:00:30 -c copy output.mp4',
        note: 'Cut position may be limited by keyframes.',
      ),
      .custom(
        title: 'Remove Audio',
        args: '-an',
        desc: 'Remove audio stream from video.',
        example: 'ffmpeg -i input.mp4 -an -c:v copy output.mp4',
      ),
      .custom(
        title: 'Remove Video',
        args: '-vn',
        desc: 'Remove video stream.',
        example: 'ffmpeg -i input.mp4 -vn -c:a copy output.mp3',
      ),
      .custom(
        title: 'Rotate 90° Clockwise',
        args: '-vf "transpose=1"',
        desc: 'Rotate video clockwise.',
        example: 'ffmpeg -i input.mp4 -vf "transpose=1" output.mp4',
      ),
      .custom(
        title: 'Rotate 90° Counterclockwise',
        args: '-vf "transpose=2"',
        desc: 'Rotate video counterclockwise.',
        example: 'ffmpeg -i input.mp4 -vf "transpose=2" output.mp4',
      ),
      .custom(
        title: 'Flip Horizontal',
        args: '-vf "hflip"',
        desc: 'Flip video horizontally.',
        example: 'ffmpeg -i input.mp4 -vf "hflip" output.mp4',
      ),
      .custom(
        title: 'Flip Vertical',
        args: '-vf "vflip"',
        desc: 'Flip video vertically.',
        example: 'ffmpeg -i input.mp4 -vf "vflip" output.mp4',
      ),
      .custom(
        title: 'Reverse Video',
        args: '-vf reverse -af areverse',
        desc: 'Reverse video and audio.',
        example: 'ffmpeg -i input.mp4 -vf reverse -af areverse output.mp4',
        note: 'May require significant memory for long videos.',
      ),
    ],
  ),

  // Video Speed
  .new(
    title: 'Video Speed',
    commands: [
      .custom(
        title: '2x Faster',
        args: '-vf "setpts=0.5*PTS" -af "atempo=2.0"',
        desc: 'Double video and audio speed.',
        example: 'ffmpeg -i input.mp4 -vf "setpts=0.5*PTS" -af "atempo=2.0" output.mp4',
      ),
      .custom(
        title: '1.5x Faster',
        args: '-vf "setpts=0.667*PTS" -af "atempo=1.5"',
        desc: 'Increase playback speed by 1.5x.',
        example: 'ffmpeg -i input.mp4 -vf "setpts=0.667*PTS" -af "atempo=1.5" output.mp4',
      ),
      .custom(
        title: '0.5x Slower',
        args: '-vf "setpts=2*PTS" -af "atempo=0.5"',
        desc: 'Half playback speed.',
        example: 'ffmpeg -i input.mp4 -vf "setpts=2*PTS" -af "atempo=0.5" output.mp4',
      ),
      .custom(
        title: '0.25x Slower',
        args: '-vf "setpts=4*PTS" -af "atempo=0.5,atempo=0.5"',
        desc: 'Quarter playback speed.',
        example: 'ffmpeg -i input.mp4 -vf "setpts=4*PTS" -af "atempo=0.5,atempo=0.5" output.mp4',
      ),
    ],
  ),

  // GIF
  .new(
    title: 'GIF',
    commands: [
      .custom(
        title: 'Video to GIF',
        args: '-vf "fps=15,scale=480:-1:flags=lanczos" -loop 0',
        desc: 'Convert video to animated GIF.',
        example: 'ffmpeg -i input.mp4 -vf "fps=15,scale=480:-1:flags=lanczos" -loop 0 output.gif',
      ),
      .custom(
        title: 'High Quality GIF',
        args: '-filter_complex "[0:v]fps=15,scale=480:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -loop 0',
        desc: 'Create optimized GIF with color palette.',
        example: 'ffmpeg -i input.mp4 -filter_complex "[0:v]fps=15,scale=480:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -loop 0 output.gif',
      ),
    ],
  ),

  // Thumbnail
  .new(
    title: 'Thumbnail',
    commands: [
      .custom(
        title: 'Extract Thumbnail',
        args: '-ss 00:00:05 -frames:v 1',
        desc: 'Extract a frame at 5 seconds.',
        example: 'ffmpeg -i input.mp4 -ss 00:00:05 -frames:v 1 thumbnail.jpg',
      ),
      .custom(
        title: 'Extract First Frame',
        args: '-frames:v 1',
        desc: 'Extract the first video frame.',
        example: 'ffmpeg -i input.mp4 -frames:v 1 thumbnail.jpg',
      ),
      .custom(
        title: 'Extract JPEG',
        args: '-ss 00:00:05 -frames:v 1 -q:v 2',
        desc: 'Extract a high-quality JPEG thumbnail.',
        example:
            'ffmpeg -i input.mp4 -ss 00:00:05 -frames:v 1 -q:v 2 thumbnail.jpg',
      ),
    ],
  ),

  // Video Filters
  .new(
    title: 'Video Filters',
    commands: [
      .custom(
        title: 'Grayscale',
        args: '-vf "format=gray"',
        desc: 'Convert video to black and white.',
        example: 'ffmpeg -i input.mp4 -vf "format=gray" output.mp4',
      ),
      .custom(
        title: 'Brightness',
        args: '-vf "eq=brightness=0.1"',
        desc: 'Increase video brightness.',
        example: 'ffmpeg -i input.mp4 -vf "eq=brightness=0.1" output.mp4',
      ),
      .custom(
        title: 'Contrast',
        args: '-vf "eq=contrast=1.5"',
        desc: 'Increase video contrast.',
        example: 'ffmpeg -i input.mp4 -vf "eq=contrast=1.5" output.mp4',
      ),
      .custom(
        title: 'Saturation',
        args: '-vf "eq=saturation=1.5"',
        desc: 'Increase color saturation.',
        example: 'ffmpeg -i input.mp4 -vf "eq=saturation=1.5" output.mp4',
      ),
      .custom(
        title: 'Blur',
        args: '-vf "boxblur=5:1"',
        desc: 'Apply blur effect.',
        example: 'ffmpeg -i input.mp4 -vf "boxblur=5:1" output.mp4',
      ),
      .custom(
        title: 'Sharpen',
        args: '-vf "unsharp=5:5:1.0"',
        desc: 'Sharpen video details.',
        example: 'ffmpeg -i input.mp4 -vf "unsharp=5:5:1.0" output.mp4',
      ),
    ],
  ),
];
