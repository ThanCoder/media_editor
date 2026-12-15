import 'package:media_editor/core/models/command_template.dart';

extension CommandTemplateListX on List<CommandTemplate> {
  void sortTitle({bool a2z = true}) {
    sort((a, b) {
      if (a2z) {
        return a.title.compareTo(b.title);
      } else {
        return b.title.compareTo(a.title);
      }
    });
  }
}

final buildinTemplates = <CommandTemplateGroup>[
  // ==========================================
  // VIDEO TO AUDIO
  // ==========================================
  .new(
    title: 'Video to Audio',
    description:
        'Extract audio from video and convert to different audio formats.',
    templates: [
      .new(
        title: 'Video to MP3',
        commands: [
          .custom(
            title: 'Video to MP3',
            args: '-vn -c:a libmp3lame -b:a 192k',
            desc: 'Extract audio and convert to MP3.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a libmp3lame -b:a 192k output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Video to M4A',
        commands: [
          .custom(
            title: 'Video to M4A',
            args: '-vn -c:a aac -b:a 192k',
            desc: 'Extract audio and convert to M4A.',
            example: 'ffmpeg -i input.mp4 -vn -c:a aac -b:a 192k output.m4a',
          ),
        ],
      ),
      .new(
        title: 'Video to WAV',
        commands: [
          .custom(
            title: 'Video to WAV',
            args: '-vn -c:a pcm_s16le -ar 44100',
            desc: 'Extract audio and convert to WAV.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a pcm_s16le -ar 44100 output.wav',
          ),
        ],
      ),
      .new(
        title: 'Video to FLAC',
        commands: [
          .custom(
            title: 'Video to FLAC',
            args: '-vn -c:a flac',
            desc: 'Extract audio and convert to FLAC.',
            example: 'ffmpeg -i input.mp4 -vn -c:a flac output.flac',
          ),
        ],
      ),
      .new(
        title: 'Video to AAC',
        commands: [
          .custom(
            title: 'Video to AAC',
            args: '-vn -c:a aac -b:a 192k -f adts',
            desc: 'Extract audio and convert to AAC.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a aac -b:a 192k -f adts output.aac',
          ),
        ],
      ),
      .new(
        title: 'Video to Opus',
        commands: [
          .custom(
            title: 'Video to Opus',
            args: '-vn -c:a libopus -b:a 128k',
            desc: 'Extract audio and convert to Opus.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a libopus -b:a 128k output.opus',
          ),
        ],
      ),
      .new(
        title: 'Video to OGG',
        commands: [
          .custom(
            title: 'Video to OGG',
            args: '-vn -c:a libvorbis -q:a 5',
            desc: 'Extract audio and convert to OGG.',
            example: 'ffmpeg -i input.mp4 -vn -c:a libvorbis -q:a 5 output.ogg',
          ),
        ],
      ),
      .new(
        title: 'Video to AIFF',
        commands: [
          .custom(
            title: 'Video to AIFF',
            args: '-vn -c:a pcm_s16be -ar 44100',
            desc: 'Extract audio and convert to AIFF.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a pcm_s16be -ar 44100 output.aiff',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // VIDEO AUDIO CHANNELS
  // ==========================================
  .new(
    title: 'Video Audio Channels',
    description: 'Modify audio channels while keeping the original video.',
    templates: [
      .new(
        title: 'Left Channel to Stereo',
        commands: [
          .custom(
            title: 'Left Channel to Stereo',
            args: '-af "pan=stereo|c0=c0|c1=c0" -c:v copy -c:a aac -b:a 192k',
            desc: 'Duplicate the left audio channel to both left and right speakers.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -c:v copy -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Right Channel to Stereo',
        commands: [
          .custom(
            title: 'Right Channel to Stereo',
            args: '-af "pan=stereo|c0=c1|c1=c1" -c:v copy -c:a aac -b:a 192k',
            desc: 'Duplicate the right audio channel to both left and right speakers.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c1|c1=c1" -c:v copy -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Stereo to Mono',
        commands: [
          .custom(
            title: 'Stereo to Mono',
            args: '-ac 1 -c:v copy -c:a aac -b:a 128k',
            desc: 'Mix stereo audio into one mono channel.',
            example: 'ffmpeg -i input.mp4 -ac 1 -c:v copy -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Mono to Stereo',
        commands: [
          .custom(
            title: 'Mono to Stereo',
            args: '-af "pan=stereo|c0=c0|c1=c0" -c:v copy -c:a aac -b:a 192k',
            desc: 'Duplicate mono audio into left and right channels.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -c:v copy -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Swap Left and Right',
        commands: [
          .custom(
            title: 'Swap Left and Right',
            args: '-af "pan=stereo|c0=c1|c1=c0" -c:v copy -c:a aac -b:a 192k',
            desc: 'Swap left and right audio channels.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c1|c1=c0" -c:v copy -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Left Channel Only',
        commands: [
          .custom(
            title: 'Left Channel Only',
            args: '-af "pan=mono|c0=c0" -c:v copy -c:a aac -b:a 128k',
            desc: 'Keep only the left audio channel as mono.',
            example: 'ffmpeg -i input.mp4 -af "pan=mono|c0=c0" -c:v copy -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Right Channel Only',
        commands: [
          .custom(
            title: 'Right Channel Only',
            args: '-af "pan=mono|c0=c1" -c:v copy -c:a aac -b:a 128k',
            desc: 'Keep only the right audio channel as mono.',
            example: 'ffmpeg -i input.mp4 -af "pan=mono|c0=c1" -c:v copy -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // AUDIO TO AUDIO
  // ==========================================
  .new(
    title: 'Audio to Audio',
    description: 'Convert audio files between different formats.',
    templates: [
      .new(
        title: 'Audio to MP3',
        commands: [
          .custom(
            title: 'Audio to MP3',
            args: '-c:a libmp3lame -b:a 192k',
            desc: 'Convert audio to MP3.',
            example: 'ffmpeg -i input.m4a -c:a libmp3lame -b:a 192k output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Audio to M4A',
        commands: [
          .custom(
            title: 'Audio to M4A',
            args: '-c:a aac -b:a 192k',
            desc: 'Convert audio to M4A.',
            example: 'ffmpeg -i input.mp3 -c:a aac -b:a 192k output.m4a',
          ),
        ],
      ),
      .new(
        title: 'Audio to WAV',
        commands: [
          .custom(
            title: 'Audio to WAV',
            args: '-c:a pcm_s16le -ar 44100',
            desc: 'Convert audio to WAV.',
            example: 'ffmpeg -i input.mp3 -c:a pcm_s16le -ar 44100 output.wav',
          ),
        ],
      ),
      .new(
        title: 'Audio to FLAC',
        commands: [
          .custom(
            title: 'Audio to FLAC',
            args: '-c:a flac',
            desc: 'Convert audio to FLAC.',
            example: 'ffmpeg -i input.mp3 -c:a flac output.flac',
          ),
        ],
      ),
      .new(
        title: 'Audio to AAC',
        commands: [
          .custom(
            title: 'Audio to AAC',
            args: '-c:a aac -b:a 192k -f adts',
            desc: 'Convert audio to AAC.',
            example:
                'ffmpeg -i input.mp3 -c:a aac -b:a 192k -f adts output.aac',
          ),
        ],
      ),
      .new(
        title: 'Audio to Opus',
        commands: [
          .custom(
            title: 'Audio to Opus',
            args: '-c:a libopus -b:a 128k',
            desc: 'Convert audio to Opus.',
            example: 'ffmpeg -i input.mp3 -c:a libopus -b:a 128k output.opus',
          ),
        ],
      ),
      .new(
        title: 'Audio to OGG',
        commands: [
          .custom(
            title: 'Audio to OGG',
            args: '-c:a libvorbis -q:a 5',
            desc: 'Convert audio to OGG.',
            example: 'ffmpeg -i input.mp3 -c:a libvorbis -q:a 5 output.ogg',
          ),
        ],
      ),
      .new(
        title: 'Audio to AIFF',
        commands: [
          .custom(
            title: 'Audio to AIFF',
            args: '-c:a pcm_s16be -ar 44100',
            desc: 'Convert audio to AIFF.',
            example: 'ffmpeg -i input.mp3 -c:a pcm_s16be -ar 44100 output.aiff',
          ),
        ],
      ),
      .new(
        title: 'Audio to WMA',
        commands: [
          .custom(
            title: 'Audio to WMA',
            args: '-c:a wmav2 -b:a 192k',
            desc: 'Convert audio to WMA.',
            example: 'ffmpeg -i input.mp3 -c:a wmav2 -b:a 192k output.wma',
          ),
        ],
      ),
      .new(
        title: 'Audio to AC3',
        commands: [
          .custom(
            title: 'Audio to AC3',
            args: '-c:a ac3 -b:a 192k',
            desc: 'Convert audio to AC3.',
            example: 'ffmpeg -i input.mp3 -c:a ac3 -b:a 192k output.ac3',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // VIDEO TO VIDEO
  // ==========================================
  .new(
    title: 'Video to Video',
    description: 'Convert video files into different video formats.',
    templates: [
      .new(
        title: 'Video to MP4',
        commands: [
          .custom(
            title: 'Video to MP4',
            args: '-c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k',
            desc: 'Convert video to MP4 using H.264.',
            example: 'ffmpeg -i input.mkv -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Video to H.265 MP4',
        commands: [
          .custom(
            title: 'Video to H.265 MP4',
            args: '-c:v libx265 -preset medium -crf 28 -c:a aac -b:a 192k',
            desc: 'Convert video to MP4 using H.265.',
            example: 'ffmpeg -i input.mkv -c:v libx265 -preset medium -crf 28 -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Video to MKV',
        commands: [
          .custom(
            title: 'Video to MKV',
            args: '-c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k',
            desc: 'Convert video to MKV.',
            example: 'ffmpeg -i input.mp4 -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k output.mkv',
          ),
        ],
      ),
      .new(
        title: 'Video to WebM',
        commands: [
          .custom(
            title: 'Video to WebM',
            args: '-c:v libvpx-vp9 -crf 30 -b:v 0 -c:a libopus -b:a 128k',
            desc: 'Convert video to WebM using VP9.',
            example: 'ffmpeg -i input.mp4 -c:v libvpx-vp9 -crf 30 -b:v 0 -c:a libopus -b:a 128k output.webm',
          ),
        ],
      ),
      .new(
        title: 'Video to AVI',
        commands: [
          .custom(
            title: 'Video to AVI',
            args: '-c:v mpeg4 -q:v 5 -c:a libmp3lame -b:a 192k',
            desc: 'Convert video to AVI.',
            example: 'ffmpeg -i input.mp4 -c:v mpeg4 -q:v 5 -c:a libmp3lame -b:a 192k output.avi',
          ),
        ],
      ),
      .new(
        title: 'Video to MOV',
        commands: [
          .custom(
            title: 'Video to MOV',
            args: '-c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k',
            desc: 'Convert video to MOV.',
            example: 'ffmpeg -i input.mp4 -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k output.mov',
          ),
        ],
      ),
      .new(
        title: 'Video to WMV',
        commands: [
          .custom(
            title: 'Video to WMV',
            args: '-c:v wmv2 -b:v 2500k -c:a wmav2 -b:a 192k',
            desc: 'Convert video to WMV.',
            example: 'ffmpeg -i input.mp4 -c:v wmv2 -b:v 2500k -c:a wmav2 -b:a 192k output.wmv',
          ),
        ],
      ),
      .new(
        title: 'Video to MPEG',
        commands: [
          .custom(
            title: 'Video to MPEG',
            args: '-c:v mpeg2video -b:v 5000k -c:a mp2 -b:a 192k',
            desc: 'Convert video to MPEG.',
            example: 'ffmpeg -i input.mp4 -c:v mpeg2video -b:v 5000k -c:a mp2 -b:a 192k output.mpg',
          ),
        ],
      ),
      .new(
        title: 'Video to 3GP',
        commands: [
          .custom(
            title: 'Video to 3GP',
            args: '-c:v h263 -s 352x288 -c:a aac -b:a 96k -f 3gp',
            desc: 'Convert video to 3GP.',
            example: 'ffmpeg -i input.mp4 -c:v h263 -s 352x288 -c:a aac -b:a 96k -f 3gp output.3gp',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // VIDEO METADATA EDITOR
  // ==========================================
  .new(
    title: 'Video Metadata Editor',
    description: 'Edit video metadata without re-encoding video or audio.',
    templates: [
      .new(
        title: 'Set Video Title',
        commands: [
          .custom(
            title: 'Set Video Title',
            args: '-map 0 -c copy -metadata title=MyVideo',
            desc: 'Change the video title metadata.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata title=MyVideo output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Artist',
        commands: [
          .custom(
            title: 'Set Artist',
            args: '-map 0 -c copy -metadata artist=MyArtist',
            desc: 'Set the artist or creator metadata.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata artist=MyArtist output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Album',
        commands: [
          .custom(
            title: 'Set Album',
            args: '-map 0 -c copy -metadata album=MyAlbum',
            desc: 'Set the album metadata.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata album=MyAlbum output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Genre',
        commands: [
          .custom(
            title: 'Set Genre',
            args: '-map 0 -c copy -metadata genre=Action',
            desc: 'Set the video genre metadata.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata genre=Action output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Description',
        commands: [
          .custom(
            title: 'Set Description',
            args: '-map 0 -c copy -metadata description=MyDescription',
            desc: 'Set the video description metadata.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata description=MyDescription output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Comment',
        commands: [
          .custom(
            title: 'Set Comment',
            args: '-map 0 -c copy -metadata comment=MyComment',
            desc: 'Add a comment to the video metadata.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata comment=MyComment output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Creation Date',
        commands: [
          .custom(
            title: 'Set Creation Date',
            args: '-map 0 -c copy -metadata date=2026-01-01',
            desc: 'Set the video creation date metadata.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata date=2026-01-01 output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Copyright',
        commands: [
          .custom(
            title: 'Set Copyright',
            args: '-map 0 -c copy -metadata copyright=MyCopyright',
            desc: 'Set copyright information.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata copyright=MyCopyright output.mp4',
          ),
        ],
      ),
    ],
  ),
  // ==========================================
  // VIDEO TO IMAGE
  // ==========================================
  .new(
    title: 'Video to Image',
    description: 'Extract frames and thumbnails from video.',
    templates: [
      .new(
        title: 'Video to JPG',
        commands: [
          .custom(
            title: 'Video to JPG',
            args: '-frames:v 1 -q:v 2',
            desc: 'Extract first frame as JPG.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 -q:v 2 output.jpg',
          ),
        ],
      ),
      .new(
        title: 'Video to PNG',
        commands: [
          .custom(
            title: 'Video to PNG',
            args: '-frames:v 1',
            desc: 'Extract first frame as PNG.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 output.png',
          ),
        ],
      ),
      .new(
        title: 'Video to WebP',
        commands: [
          .custom(
            title: 'Video to WebP',
            args: '-frames:v 1 -c:v libwebp -quality 90',
            desc: 'Extract first frame as WebP.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 -c:v libwebp -quality 90 output.webp',
          ),
        ],
      ),
      .new(
        title: 'Video to BMP',
        commands: [
          .custom(
            title: 'Video to BMP',
            args: '-frames:v 1',
            desc: 'Extract first frame as BMP.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 output.bmp',
          ),
        ],
      ),
      .new(
        title: 'Video to TIFF',
        commands: [
          .custom(
            title: 'Video to TIFF',
            args: '-frames:v 1',
            desc: 'Extract first frame as TIFF.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 output.tiff',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // VIDEO ANIMATION
  // ==========================================
  .new(
    title: 'Video to Animation',
    description: 'Convert video into animated image formats.',
    templates: [
      .new(
        title: 'Video to GIF',
        commands: [
          .custom(
            title: 'Video to GIF',
            args: '-vf "fps=15,scale=480:-1:flags=lanczos" -loop 0',
            desc: 'Convert video to animated GIF.',
            example: 'ffmpeg -i input.mp4 -vf "fps=15,scale=480:-1:flags=lanczos" -loop 0 output.gif',
          ),
        ],
      ),
      .new(
        title: 'Video to APNG',
        commands: [
          .custom(
            title: 'Video to APNG',
            args: '-plays 0 -f apng',
            desc: 'Convert video to animated PNG.',
            example: 'ffmpeg -i input.mp4 -plays 0 -f apng output.png',
          ),
        ],
      ),
      .new(
        title: 'Video to Animated WebP',
        commands: [
          .custom(
            title: 'Video to Animated WebP',
            args: '-c:v libwebp_anim -lossless 0 -quality 80 -loop 0',
            desc: 'Convert video to animated WebP.',
            example: 'ffmpeg -i input.mp4 -c:v libwebp_anim -lossless 0 -quality 80 -loop 0 output.webp',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // IMAGE TO IMAGE
  // ==========================================
  .new(
    title: 'Image Conversion',
    description: 'Convert images into different formats.',
    templates: [
      .new(
        title: 'Image to JPG',
        commands: [
          .custom(
            title: 'Image to JPG',
            args: '-frames:v 1 -q:v 2',
            desc: 'Convert image to JPG.',
            example: 'ffmpeg -i input.png -frames:v 1 -q:v 2 output.jpg',
          ),
        ],
      ),
      .new(
        title: 'Image to PNG',
        commands: [
          .custom(
            title: 'Image to PNG',
            args: '-frames:v 1',
            desc: 'Convert image to PNG.',
            example: 'ffmpeg -i input.jpg -frames:v 1 output.png',
          ),
        ],
      ),
      .new(
        title: 'Image to WebP',
        commands: [
          .custom(
            title: 'Image to WebP',
            args: '-frames:v 1 -c:v libwebp -quality 85',
            desc: 'Convert image to WebP.',
            example: 'ffmpeg -i input.png -frames:v 1 -c:v libwebp -quality 85 output.webp',
          ),
        ],
      ),
      .new(
        title: 'Image to BMP',
        commands: [
          .custom(
            title: 'Image to BMP',
            args: '-frames:v 1',
            desc: 'Convert image to BMP.',
            example: 'ffmpeg -i input.png -frames:v 1 output.bmp',
          ),
        ],
      ),
      .new(
        title: 'Image to TIFF',
        commands: [
          .custom(
            title: 'Image to TIFF',
            args: '-frames:v 1 -compression_algo lzw',
            desc: 'Convert image to TIFF.',
            example: 'ffmpeg -i input.png -frames:v 1 -compression_algo lzw output.tiff',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // VIDEO COMPRESSION
  // ==========================================
  .new(
    title: 'Video Compression',
    description: 'Reduce video file size while maintaining quality.',
    templates: [
      .new(
        title: 'Compress Video H.264',
        commands: [
          .custom(
            title: 'Compress Video H.264',
            args: '-c:v libx264 -crf 28 -preset medium -c:a aac -b:a 128k',
            desc: 'Compress video using H.264.',
            example: 'ffmpeg -i input.mp4 -c:v libx264 -crf 28 -preset medium -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Compress Video H.265',
        commands: [
          .custom(
            title: 'Compress Video H.265',
            args: '-c:v libx265 -crf 28 -preset medium -c:a aac -b:a 128k',
            desc: 'Compress video using H.265.',
            example: 'ffmpeg -i input.mp4 -c:v libx265 -crf 28 -preset medium -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Compress Video Low Size',
        commands: [
          .custom(
            title: 'Compress Video Low Size',
            args: '-c:v libx264 -crf 32 -preset slow -c:a aac -b:a 96k',
            desc: 'Create a smaller video file.',
            example: 'ffmpeg -i input.mp4 -c:v libx264 -crf 32 -preset slow -c:a aac -b:a 96k output.mp4',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // AUDIO COMPRESSION
  // ==========================================
  .new(
    title: 'Audio Compression',
    description: 'Reduce audio file size using different bitrates.',
    templates: [
      .new(
        title: 'Compress Audio 128k',
        commands: [
          .custom(
            title: 'Compress Audio 128k',
            args: '-c:a libmp3lame -b:a 128k',
            desc: 'Compress audio to MP3 128kbps.',
            example: 'ffmpeg -i input.mp3 -c:a libmp3lame -b:a 128k output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Compress Audio 96k',
        commands: [
          .custom(
            title: 'Compress Audio 96k',
            args: '-c:a libmp3lame -b:a 96k',
            desc: 'Compress audio to MP3 96kbps.',
            example: 'ffmpeg -i input.mp3 -c:a libmp3lame -b:a 96k output.mp3',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // VIDEO EDITING
  // ==========================================
  .new(
    title: 'Video Editing',
    description: 'Trim, resize, rotate and modify videos.',
    templates: [
      .new(
        title: 'Trim Video',
        commands: [
          .custom(
            title: 'Trim Video',
            args: '-ss 00:00:10 -to 00:00:30 -c copy',
            desc: 'Cut video between 10 and 30 seconds.',
            example: 'ffmpeg -i input.mp4 -ss 00:00:10 -to 00:00:30 -c copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Trim Video Accurate',
        commands: [
          .custom(
            title: 'Trim Video Accurate',
            args: '-ss 00:00:10 -to 00:00:30 -c:v libx264 -c:a aac',
            desc: 'Accurately trim video by re-encoding.',
            example: 'ffmpeg -i input.mp4 -ss 00:00:10 -to 00:00:30 -c:v libx264 -c:a aac output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Resize Video 1080p',
        commands: [
          .custom(
            title: 'Resize Video 1080p',
            args: '-vf scale=-2:1080 -c:a copy',
            desc: 'Resize video to 1080p.',
            example:
                'ffmpeg -i input.mp4 -vf scale=-2:1080 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Resize Video 720p',
        commands: [
          .custom(
            title: 'Resize Video 720p',
            args: '-vf scale=-2:720 -c:a copy',
            desc: 'Resize video to 720p.',
            example:
                'ffmpeg -i input.mp4 -vf scale=-2:720 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Resize Video 480p',
        commands: [
          .custom(
            title: 'Resize Video 480p',
            args: '-vf scale=-2:480 -c:a copy',
            desc: 'Resize video to 480p.',
            example:
                'ffmpeg -i input.mp4 -vf scale=-2:480 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Crop Video',
        commands: [
          .custom(
            title: 'Crop Video',
            args: '-vf crop=1280:720:0:0 -c:a copy',
            desc: 'Crop video to 1280x720.',
            example: 'ffmpeg -i input.mp4 -vf crop=1280:720:0:0 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Rotate Video 90°',
        commands: [
          .custom(
            title: 'Rotate Video 90°',
            args: '-vf transpose=1 -c:a copy',
            desc: 'Rotate video clockwise by 90 degrees.',
            example: 'ffmpeg -i input.mp4 -vf transpose=1 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Flip Video Horizontal',
        commands: [
          .custom(
            title: 'Flip Video Horizontal',
            args: '-vf hflip -c:a copy',
            desc: 'Flip video horizontally.',
            example: 'ffmpeg -i input.mp4 -vf hflip -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Flip Video Vertical',
        commands: [
          .custom(
            title: 'Flip Video Vertical',
            args: '-vf vflip -c:a copy',
            desc: 'Flip video vertically.',
            example: 'ffmpeg -i input.mp4 -vf vflip -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Change Video Speed 2x',
        commands: [
          .custom(
            title: 'Change Video Speed 2x',
            args: '-vf "setpts=0.5*PTS" -af atempo=2',
            desc: 'Double video and audio speed.',
            example: 'ffmpeg -i input.mp4 -vf "setpts=0.5*PTS" -af atempo=2 output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Change Video Speed 0.5x',
        commands: [
          .custom(
            title: 'Change Video Speed 0.5x',
            args: '-vf "setpts=2*PTS" -af atempo=0.5',
            desc: 'Slow down video and audio to half speed.',
            example: 'ffmpeg -i input.mp4 -vf "setpts=2*PTS" -af atempo=0.5 output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Remove Video Audio',
        commands: [
          .custom(
            title: 'Remove Video Audio',
            args: '-an -c:v copy',
            desc: 'Remove audio from video.',
            example: 'ffmpeg -i input.mp4 -an -c:v copy output.mp4',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // AUDIO EDITING
  // ==========================================
  .new(
    title: 'Audio Editing',
    description: 'Modify, trim and adjust audio.',
    templates: [
      .new(
        title: 'Trim Audio',
        commands: [
          .custom(
            title: 'Trim Audio',
            args: '-ss 00:00:10 -to 00:00:30',
            desc: 'Cut audio between 10 and 30 seconds.',
            example: 'ffmpeg -i input.mp3 -ss 00:00:10 -to 00:00:30 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Increase Audio Volume',
        commands: [
          .custom(
            title: 'Increase Audio Volume',
            args: '-af volume=2',
            desc: 'Increase audio volume by 2 times.',
            example: 'ffmpeg -i input.mp3 -af volume=2 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Normalize Audio',
        commands: [
          .custom(
            title: 'Normalize Audio',
            args: '-af loudnorm',
            desc: 'Normalize audio loudness.',
            example: 'ffmpeg -i input.mp3 -af loudnorm output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Audio Fade In',
        commands: [
          .custom(
            title: 'Audio Fade In',
            args: '-af afade=t=in:st=0:d=3',
            desc: 'Apply a 3-second audio fade-in.',
            example: 'ffmpeg -i input.mp3 -af afade=t=in:st=0:d=3 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Audio Fade Out',
        commands: [
          .custom(
            title: 'Audio Fade Out',
            args: '-af afade=t=out:st=10:d=3',
            desc: 'Apply a 3-second audio fade-out.',
            example: 'ffmpeg -i input.mp3 -af afade=t=out:st=10:d=3 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Audio Speed 2x',
        commands: [
          .custom(
            title: 'Audio Speed 2x',
            args: '-af atempo=2',
            desc: 'Double audio playback speed.',
            example: 'ffmpeg -i input.mp3 -af atempo=2 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Audio Speed 0.5x',
        commands: [
          .custom(
            title: 'Audio Speed 0.5x',
            args: '-af atempo=0.5',
            desc: 'Slow down audio to half speed.',
            example: 'ffmpeg -i input.mp3 -af atempo=0.5 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Audio Mono to Stereo',
        commands: [
          .custom(
            title: 'Mono to Stereo',
            args: '-af "pan=stereo|c0=c0|c1=c0" -ac 2',
            desc: 'Duplicate mono audio into left and right channels.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -ac 2 -c:v copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Audio Left to Stereo',
        commands: [
          .custom(
            title: 'Left to Stereo',
            args: '-af "pan=stereo|c0=c0|c1=c0"',
            desc: 'Duplicate left channel to both speakers.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -c:v copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Audio Right to Stereo',
        commands: [
          .custom(
            title: 'Right to Stereo',
            args: '-af "pan=stereo|c0=c1|c1=c1"',
            desc: 'Duplicate right channel to both speakers.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c1|c1=c1" -c:v copy output.mp4',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // AUDIO CHANNELS
  // ==========================================
  .new(
    title: 'Audio Channels',
    description: 'Change mono, stereo and multi-channel audio layouts.',
    templates: [
      .new(
        title: 'Stereo to Mono',
        commands: [
          .custom(
            title: 'Stereo to Mono',
            args: '-ac 1',
            desc: 'Mix stereo audio into mono.',
            example: 'ffmpeg -i input.mp3 -ac 1 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Mono to Stereo',
        commands: [
          .custom(
            title: 'Mono to Stereo',
            args: '-ac 2',
            desc: 'Convert mono audio to two identical channels.',
            example: 'ffmpeg -i input.mp3 -ac 2 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Swap Left and Right',
        commands: [
          .custom(
            title: 'Swap Left and Right',
            args: '-af "pan=stereo|c0=c1|c1=c0"',
            desc: 'Swap left and right audio channels.',
            example:
                'ffmpeg -i input.mp3 -af "pan=stereo|c0=c1|c1=c0" output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Left Channel Only',
        commands: [
          .custom(
            title: 'Left Channel Only',
            args: '-af "pan=mono|c0=c0"',
            desc: 'Extract left audio channel.',
            example: 'ffmpeg -i input.mp4 -af "pan=mono|c0=c0" output.mp3',
          ),
        ],
      ),
      .new(
        title: 'Right Channel Only',
        commands: [
          .custom(
            title: 'Right Channel Only',
            args: '-af "pan=mono|c0=c1"',
            desc: 'Extract right audio channel.',
            example: 'ffmpeg -i input.mp4 -af "pan=mono|c0=c1" output.mp3',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // METADATA TOOLS
  // ==========================================
  .new(
    title: 'Metadata Tools',
    description: 'Copy, remove and manage metadata and chapters.',
    templates: [
      .new(
        title: 'Remove All Metadata',
        commands: [
          .custom(
            title: 'Remove All Metadata',
            args: '-map 0 -map_metadata -1 -c copy',
            desc: 'Remove global metadata while keeping media streams.',
            example: 'ffmpeg -i input.mp4 -map 0 -map_metadata -1 -c copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Copy Original Metadata',
        commands: [
          .custom(
            title: 'Copy Original Metadata',
            args: '-map 0 -map_metadata 0 -c copy',
            desc: 'Explicitly copy metadata from the original input.',
            example:
                'ffmpeg -i input.mp4 -map 0 -map_metadata 0 -c copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Remove Chapters',
        commands: [
          .custom(
            title: 'Remove Chapters',
            args: '-map 0 -map_chapters -1 -c copy',
            desc: 'Remove chapter information while keeping other streams.',
            example: 'ffmpeg -i input.mp4 -map 0 -map_chapters -1 -c copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Remove Metadata and Chapters',
        commands: [
          .custom(
            title: 'Remove Metadata and Chapters',
            args: '-map 0 -map_metadata -1 -map_chapters -1 -c copy',
            desc: 'Remove global metadata and chapter information.',
            example: 'ffmpeg -i input.mp4 -map 0 -map_metadata -1 -map_chapters -1 -c copy output.mp4',
          ),
        ],
      ),
    ],
  ),

  // ==========================================
  // STREAM METADATA EDITOR
  // ==========================================
  .new(
    title: 'Stream Metadata Editor',
    description: 'Edit audio and video stream metadata.',
    templates: [
      .new(
        title: 'Set Audio Language English',
        commands: [
          .custom(
            title: 'Set Audio Language English',
            args: '-map 0 -c copy -metadata:s:a:0 language=eng',
            desc: 'Set the first audio stream language to English.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata:s:a:0 language=eng output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Audio Language Burmese',
        commands: [
          .custom(
            title: 'Set Audio Language Burmese',
            args: '-map 0 -c copy -metadata:s:a:0 language=mya',
            desc: 'Set the first audio stream language to Burmese.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata:s:a:0 language=mya output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Audio Track Title',
        commands: [
          .custom(
            title: 'Set Audio Track Title',
            args: '-map 0 -c copy -metadata:s:a:0 title=MainAudio',
            desc: 'Set the first audio stream title.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata:s:a:0 title=MainAudio output.mp4',
          ),
        ],
      ),
      .new(
        title: 'Set Video Stream Title',
        commands: [
          .custom(
            title: 'Set Video Stream Title',
            args: '-map 0 -c copy -metadata:s:v:0 title=MainVideo',
            desc: 'Set the first video stream title.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata:s:v:0 title=MainVideo output.mp4',
          ),
        ],
      ),
    ],
  ),

  ///
];
