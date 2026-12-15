import 'package:media_editor/core/models/command_template.dart';

final buildinMyanmarTemplates = <CommandTemplateGroup>[
  // ==========================================
  // VIDEO TO AUDIO
  // ==========================================
  .new(
    title: 'ဗီဒီယိုမှ အသံဖိုင်သို့ ပြောင်းခြင်း',
    description: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး အသံဖိုင်အမျိုးအစား အမျိုးမျိုးသို့ ပြောင်းပေးသည်.',
    templates: [
      .new(
        title: 'ဗီဒီယိုမှ MP3 အသံဖိုင်သို့',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ MP3 အသံဖိုင်သို့',
            args: '-vn -c:a libmp3lame -b:a 192k',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး MP3 ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a libmp3lame -b:a 192k output.mp3',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ M4A အသံဖိုင်သို့',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ M4A အသံဖိုင်သို့',
            args: '-vn -c:a aac -b:a 192k',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး M4A ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vn -c:a aac -b:a 192k output.m4a',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ WAV အသံဖိုင်သို့',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ WAV အသံဖိုင်သို့',
            args: '-vn -c:a pcm_s16le -ar 44100',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး WAV ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a pcm_s16le -ar 44100 output.wav',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ FLAC အသံဖိုင်သို့',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ FLAC အသံဖိုင်သို့',
            args: '-vn -c:a flac',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး FLAC ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vn -c:a flac output.flac',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ AAC အသံဖိုင်သို့',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ AAC အသံဖိုင်သို့',
            args: '-vn -c:a aac -b:a 192k -f adts',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး AAC ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a aac -b:a 192k -f adts output.aac',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ Opus အသံဖိုင်သို့',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ Opus အသံဖိုင်သို့',
            args: '-vn -c:a libopus -b:a 128k',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး Opus ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example:
                'ffmpeg -i input.mp4 -vn -c:a libopus -b:a 128k output.opus',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ OGG အသံဖိုင်သို့',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ OGG အသံဖိုင်သို့',
            args: '-vn -c:a libvorbis -q:a 5',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး OGG ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vn -c:a libvorbis -q:a 5 output.ogg',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ AIFF အသံဖိုင်သို့',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ AIFF အသံဖိုင်သို့',
            args: '-vn -c:a pcm_s16be -ar 44100',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ထုတ်ယူပြီး AIFF ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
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
    title: 'ဗီဒီယိုအသံ ချန်နယ်များ ပြင်ဆင်ခြင်း',
    description: 'မူရင်းဗီဒီယိုကို မပြောင်းလဲဘဲ အသံချန်နယ်များကို ပြင်ဆင်ပေးသည်.',
    templates: [
      .new(
        title: 'ဘယ်ဘက်အသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ဘယ်ဘက်အသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
            args: '-af "pan=stereo|c0=c0|c1=c0" -c:v copy -c:a aac -b:a 192k',
            desc: 'ဘယ်ဘက်အသံချန်နယ်ကို ဘယ်/ညာ စပီကာနှစ်ဖက်လုံးတွင် တူညီစွာ ဖွင့်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -c:v copy -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ညာဘက်အသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ညာဘက်အသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
            args: '-af "pan=stereo|c0=c1|c1=c1" -c:v copy -c:a aac -b:a 192k',
            desc: 'ညာဘက်အသံချန်နယ်ကို ဘယ်/ညာ စပီကာနှစ်ဖက်လုံးတွင် တူညီစွာ ဖွင့်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c1|c1=c1" -c:v copy -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'စတီရီယိုမှ မိုနိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'စတီရီယိုမှ မိုနိုသို့ ပြောင်းခြင်း',
            args: '-ac 1 -c:v copy -c:a aac -b:a 128k',
            desc: 'စတီရီယိုအသံနှစ်ချန်နယ်ကို မိုနိုအသံတစ်ချန်နယ်အဖြစ် ပေါင်းစပ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -ac 1 -c:v copy -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'မိုနိုမှ စတီရီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'မိုနိုမှ စတီရီယိုသို့ ပြောင်းခြင်း',
            args: '-af "pan=stereo|c0=c0|c1=c0" -c:v copy -c:a aac -b:a 192k',
            desc: 'မိုနိုအသံကို ဘယ်/ညာ အသံချန်နယ်နှစ်ခုလုံးတွင် တူညီစွာ ထုတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -c:v copy -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဘယ်/ညာ အသံချန်နယ်များ နေရာလဲခြင်း',
        commands: [
          .custom(
            title: 'ဘယ်/ညာ အသံချန်နယ်များ နေရာလဲခြင်း',
            args: '-af "pan=stereo|c0=c1|c1=c0" -c:v copy -c:a aac -b:a 192k',
            desc: 'ဘယ်/ညာ အသံချန်နယ်များကို နေရာလဲပေးသည်.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c1|c1=c0" -c:v copy -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဘယ်ဘက်အသံချန်နယ် တစ်ခုတည်းကို အသုံးပြုခြင်း',
        commands: [
          .custom(
            title: 'ဘယ်ဘက်အသံချန်နယ် တစ်ခုတည်းကို အသုံးပြုခြင်း',
            args: '-af "pan=mono|c0=c0" -c:v copy -c:a aac -b:a 128k',
            desc: 'ဘယ်ဘက်အသံချန်နယ်တစ်ခုတည်းကို မိုနိုအသံအဖြစ် ထားရှိပေးသည်.',
            example: 'ffmpeg -i input.mp4 -af "pan=mono|c0=c0" -c:v copy -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ညာဘက်အသံချန်နယ် တစ်ခုတည်းကို အသုံးပြုခြင်း',
        commands: [
          .custom(
            title: 'ညာဘက်အသံချန်နယ် တစ်ခုတည်းကို အသုံးပြုခြင်း',
            args: '-af "pan=mono|c0=c1" -c:v copy -c:a aac -b:a 128k',
            desc: 'ညာဘက်အသံချန်နယ်တစ်ခုတည်းကို မိုနိုအသံအဖြစ် ထားရှိပေးသည်.',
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
    title: 'အသံဖိုင်အမျိုးအစား ပြောင်းခြင်း',
    description: 'အသံဖိုင်များကို အမျိုးအစားအမျိုးမျိုးအကြား ပြောင်းပေးသည်.',
    templates: [
      .new(
        title: 'MP3 အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'MP3 အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a libmp3lame -b:a 192k',
            desc: 'အသံဖိုင်ကို MP3 ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.m4a -c:a libmp3lame -b:a 192k output.mp3',
          ),
        ],
      ),
      .new(
        title: 'M4A အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'M4A အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a aac -b:a 192k',
            desc: 'အသံဖိုင်ကို M4A ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp3 -c:a aac -b:a 192k output.m4a',
          ),
        ],
      ),
      .new(
        title: 'WAV အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'WAV အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a pcm_s16le -ar 44100',
            desc: 'အသံဖိုင်ကို WAV ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp3 -c:a pcm_s16le -ar 44100 output.wav',
          ),
        ],
      ),
      .new(
        title: 'FLAC အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'FLAC အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a flac',
            desc: 'အသံဖိုင်ကို FLAC ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp3 -c:a flac output.flac',
          ),
        ],
      ),
      .new(
        title: 'AAC အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'AAC အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a aac -b:a 192k -f adts',
            desc: 'အသံဖိုင်ကို AAC ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example:
                'ffmpeg -i input.mp3 -c:a aac -b:a 192k -f adts output.aac',
          ),
        ],
      ),
      .new(
        title: 'Opus အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'Opus အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a libopus -b:a 128k',
            desc: 'အသံဖိုင်ကို Opus ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp3 -c:a libopus -b:a 128k output.opus',
          ),
        ],
      ),
      .new(
        title: 'OGG အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'OGG အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a libvorbis -q:a 5',
            desc: 'အသံဖိုင်ကို OGG ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp3 -c:a libvorbis -q:a 5 output.ogg',
          ),
        ],
      ),
      .new(
        title: 'AIFF အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'AIFF အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a pcm_s16be -ar 44100',
            desc: 'အသံဖိုင်ကို AIFF ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp3 -c:a pcm_s16be -ar 44100 output.aiff',
          ),
        ],
      ),
      .new(
        title: 'WMA အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'WMA အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a wmav2 -b:a 192k',
            desc: 'အသံဖိုင်ကို WMA ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp3 -c:a wmav2 -b:a 192k output.wma',
          ),
        ],
      ),
      .new(
        title: 'AC3 အသံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'AC3 အသံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-c:a ac3 -b:a 192k',
            desc: 'အသံဖိုင်ကို AC3 ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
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
    title: 'ဗီဒီယိုဖိုင်အမျိုးအစား ပြောင်းခြင်း',
    description: 'ဗီဒီယိုဖိုင်များကို အမျိုးအစားအမျိုးမျိုးအကြား ပြောင်းပေးသည်.',
    templates: [
      .new(
        title: 'MP4 ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'MP4 ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k',
            desc: 'H.264 codec ကို အသုံးပြုပြီး ဗီဒီယိုကို MP4 ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mkv -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'H.265 MP4 ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'H.265 MP4 ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v libx265 -preset medium -crf 28 -c:a aac -b:a 192k',
            desc: 'H.265 codec ကို အသုံးပြုပြီး ဗီဒီယိုကို MP4 ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mkv -c:v libx265 -preset medium -crf 28 -c:a aac -b:a 192k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'MKV ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'MKV ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k',
            desc: 'ဗီဒီယိုကို MKV ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k output.mkv',
          ),
        ],
      ),
      .new(
        title: 'WebM ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'WebM ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v libvpx-vp9 -crf 30 -b:v 0 -c:a libopus -b:a 128k',
            desc: 'VP9 codec ကို အသုံးပြုပြီး ဗီဒီယိုကို WebM ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -c:v libvpx-vp9 -crf 30 -b:v 0 -c:a libopus -b:a 128k output.webm',
          ),
        ],
      ),
      .new(
        title: 'AVI ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'AVI ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v mpeg4 -q:v 5 -c:a libmp3lame -b:a 192k',
            desc: 'ဗီဒီယိုကို AVI ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -c:v mpeg4 -q:v 5 -c:a libmp3lame -b:a 192k output.avi',
          ),
        ],
      ),
      .new(
        title: 'MOV ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'MOV ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k',
            desc: 'ဗီဒီယိုကို MOV ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k output.mov',
          ),
        ],
      ),
      .new(
        title: 'WMV ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'WMV ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v wmv2 -b:v 2500k -c:a wmav2 -b:a 192k',
            desc: 'ဗီဒီယိုကို WMV ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -c:v wmv2 -b:v 2500k -c:a wmav2 -b:a 192k output.wmv',
          ),
        ],
      ),
      .new(
        title: 'MPEG ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'MPEG ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v mpeg2video -b:v 5000k -c:a mp2 -b:a 192k',
            desc: 'ဗီဒီယိုကို MPEG ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -c:v mpeg2video -b:v 5000k -c:a mp2 -b:a 192k output.mpg',
          ),
        ],
      ),
      .new(
        title: '3GP ဗီဒီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: '3GP ဗီဒီယိုသို့ ပြောင်းခြင်း',
            args: '-c:v h263 -s 352x288 -c:a aac -b:a 96k -f 3gp',
            desc: 'ဗီဒီယိုကို 3GP ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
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
    title: 'ဗီဒီယို အချက်အလက်များ ပြင်ဆင်ခြင်း',
    description: 'ဗီဒီယိုနှင့် အသံကို ပြန်လည်ကုဒ်မပြောင်းဘဲ ဗီဒီယိုမီတာဒေတာကို ပြင်ဆင်ပေးသည်.',
    templates: [
      .new(
        title: 'ဗီဒီယို ခေါင်းစဉ် သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယို ခေါင်းစဉ် သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata title=MyVideo',
            desc: 'ဗီဒီယို၏ ခေါင်းစဉ်မီတာဒေတာကို ပြောင်းလဲပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata title=MyVideo output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဖန်တီးသူအမည် သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'ဖန်တီးသူအမည် သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata artist=MyArtist',
            desc: 'ဖန်တီးသူ သို့မဟုတ် အနုပညာရှင်အမည်ကို မီတာဒေတာအဖြစ် သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata artist=MyArtist output.mp4',
          ),
        ],
      ),
      .new(
        title: 'အယ်လ်ဘမ်အမည် သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'အယ်လ်ဘမ်အမည် သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata album=MyAlbum',
            desc: 'အယ်လ်ဘမ်အမည်ကို မီတာဒေတာအဖြစ် သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata album=MyAlbum output.mp4',
          ),
        ],
      ),
      .new(
        title: 'အမျိုးအစား သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'အမျိုးအစား သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata genre=Action',
            desc: 'ဗီဒီယိုအမျိုးအစားကို မီတာဒေတာအဖြစ် သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata genre=Action output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဖော်ပြချက် သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'ဖော်ပြချက် သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata description=MyDescription',
            desc: 'ဗီဒီယိုဖော်ပြချက်ကို မီတာဒေတာအဖြစ် သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata description=MyDescription output.mp4',
          ),
        ],
      ),
      .new(
        title: 'မှတ်ချက် ထည့်သွင်းခြင်း',
        commands: [
          .custom(
            title: 'မှတ်ချက် ထည့်သွင်းခြင်း',
            args: '-map 0 -c copy -metadata comment=MyComment',
            desc: 'ဗီဒီယိုမီတာဒေတာတွင် မှတ်ချက်တစ်ခု ထည့်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata comment=MyComment output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဖန်တီးသည့် ရက်စွဲ သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'ဖန်တီးသည့် ရက်စွဲ သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata date=2026-01-01',
            desc: 'ဗီဒီယိုဖန်တီးသည့်ရက်စွဲကို မီတာဒေတာအဖြစ် သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata date=2026-01-01 output.mp4',
          ),
        ],
      ),
      .new(
        title: 'မူပိုင်ခွင့် အချက်အလက် သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'မူပိုင်ခွင့် အချက်အလက် သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata copyright=MyCopyright',
            desc: 'မူပိုင်ခွင့်ဆိုင်ရာ အချက်အလက်ကို သတ်မှတ်ပေးသည်.',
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
    title: 'ဗီဒီယိုမှ ပုံရိပ်ထုတ်ယူခြင်း',
    description: 'ဗီဒီယိုထဲမှ Frame များနှင့် Thumbnail ပုံများကို ထုတ်ယူပေးသည်.',
    templates: [
      .new(
        title: 'ဗီဒီယိုမှ JPG ပုံထုတ်ယူခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ JPG ပုံထုတ်ယူခြင်း',
            args: '-frames:v 1 -q:v 2',
            desc: 'ဗီဒီယို၏ ပထမဆုံး Frame ကို JPG ပုံအဖြစ် ထုတ်ယူပေးသည်.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 -q:v 2 output.jpg',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ PNG ပုံထုတ်ယူခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ PNG ပုံထုတ်ယူခြင်း',
            args: '-frames:v 1',
            desc: 'ဗီဒီယို၏ ပထမဆုံး Frame ကို PNG ပုံအဖြစ် ထုတ်ယူပေးသည်.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 output.png',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ WebP ပုံထုတ်ယူခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ WebP ပုံထုတ်ယူခြင်း',
            args: '-frames:v 1 -c:v libwebp -quality 90',
            desc: 'ဗီဒီယို၏ ပထမဆုံး Frame ကို WebP ပုံအဖြစ် ထုတ်ယူပေးသည်.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 -c:v libwebp -quality 90 output.webp',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ BMP ပုံထုတ်ယူခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ BMP ပုံထုတ်ယူခြင်း',
            args: '-frames:v 1',
            desc: 'ဗီဒီယို၏ ပထမဆုံး Frame ကို BMP ပုံအဖြစ် ထုတ်ယူပေးသည်.',
            example: 'ffmpeg -i input.mp4 -frames:v 1 output.bmp',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ TIFF ပုံထုတ်ယူခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ TIFF ပုံထုတ်ယူခြင်း',
            args: '-frames:v 1',
            desc: 'ဗီဒီယို၏ ပထမဆုံး Frame ကို TIFF ပုံအဖြစ် ထုတ်ယူပေးသည်.',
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
    title: 'ဗီဒီယိုမှ လှုပ်ရှားပုံဖိုင် ပြောင်းခြင်း',
    description: 'ဗီဒီယိုကို လှုပ်ရှားပုံဖိုင် အမျိုးအစားများအဖြစ် ပြောင်းပေးသည်.',
    templates: [
      .new(
        title: 'ဗီဒီယိုမှ GIF လှုပ်ရှားပုံ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ GIF လှုပ်ရှားပုံ ပြောင်းခြင်း',
            args: '-vf "fps=15,scale=480:-1:flags=lanczos" -loop 0',
            desc: 'ဗီဒီယိုကို လှုပ်ရှားနိုင်သော GIF ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vf "fps=15,scale=480:-1:flags=lanczos" -loop 0 output.gif',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ APNG လှုပ်ရှားပုံ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ APNG လှုပ်ရှားပုံ ပြောင်းခြင်း',
            args: '-plays 0 -f apng',
            desc: 'ဗီဒီယိုကို လှုပ်ရှားနိုင်သော PNG ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp4 -plays 0 -f apng output.png',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုမှ Animated WebP ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုမှ Animated WebP ပြောင်းခြင်း',
            args: '-c:v libwebp_anim -lossless 0 -quality 80 -loop 0',
            desc: 'ဗီဒီယိုကို လှုပ်ရှားနိုင်သော WebP ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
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
    title: 'ပုံဖိုင်အမျိုးအစား ပြောင်းခြင်း',
    description: 'ပုံဖိုင်များကို အမျိုးအစားအမျိုးမျိုးအဖြစ် ပြောင်းပေးသည်.',
    templates: [
      .new(
        title: 'JPG ပုံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'JPG ပုံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-frames:v 1 -q:v 2',
            desc: 'ပုံဖိုင်ကို JPG ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.png -frames:v 1 -q:v 2 output.jpg',
          ),
        ],
      ),
      .new(
        title: 'PNG ပုံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'PNG ပုံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-frames:v 1',
            desc: 'ပုံဖိုင်ကို PNG ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.jpg -frames:v 1 output.png',
          ),
        ],
      ),
      .new(
        title: 'WebP ပုံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'WebP ပုံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-frames:v 1 -c:v libwebp -quality 85',
            desc: 'ပုံဖိုင်ကို WebP ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.png -frames:v 1 -c:v libwebp -quality 85 output.webp',
          ),
        ],
      ),
      .new(
        title: 'BMP ပုံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'BMP ပုံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-frames:v 1',
            desc: 'ပုံဖိုင်ကို BMP ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.png -frames:v 1 output.bmp',
          ),
        ],
      ),
      .new(
        title: 'TIFF ပုံဖိုင်သို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'TIFF ပုံဖိုင်သို့ ပြောင်းခြင်း',
            args: '-frames:v 1 -compression_algo lzw',
            desc: 'ပုံဖိုင်ကို TIFF ဖိုင်အဖြစ် ပြောင်းပေးသည်.',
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
    title: 'ဗီဒီယိုဖိုင် အရွယ်အစား လျှော့ချခြင်း',
    description: 'အရည်အသွေးကို ထိန်းသိမ်းထားရင်း ဗီဒီယိုဖိုင်အရွယ်အစားကို လျှော့ချပေးသည်.',
    templates: [
      .new(
        title: 'H.264 ဗီဒီယို အရွယ်အစား လျှော့ချခြင်း',
        commands: [
          .custom(
            title: 'H.264 ဗီဒီယို အရွယ်အစား လျှော့ချခြင်း',
            args: '-c:v libx264 -crf 28 -preset medium -c:a aac -b:a 128k',
            desc: 'H.264 codec ကို အသုံးပြုပြီး ဗီဒီယိုဖိုင်အရွယ်အစားကို လျှော့ချပေးသည်.',
            example: 'ffmpeg -i input.mp4 -c:v libx264 -crf 28 -preset medium -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'H.265 ဗီဒီယို အရွယ်အစား လျှော့ချခြင်း',
        commands: [
          .custom(
            title: 'H.265 ဗီဒီယို အရွယ်အစား လျှော့ချခြင်း',
            args: '-c:v libx265 -crf 28 -preset medium -c:a aac -b:a 128k',
            desc: 'H.265 codec ကို အသုံးပြုပြီး ဗီဒီယိုဖိုင်အရွယ်အစားကို လျှော့ချပေးသည်.',
            example: 'ffmpeg -i input.mp4 -c:v libx265 -crf 28 -preset medium -c:a aac -b:a 128k output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုကို ဖိုင်ဆိုဒ် ပိုသေးအောင် လျှော့ချခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုကို ဖိုင်ဆိုဒ် ပိုသေးအောင် လျှော့ချခြင်း',
            args: '-c:v libx264 -crf 32 -preset slow -c:a aac -b:a 96k',
            desc: 'ဖိုင်ဆိုဒ် ပိုမိုသေးငယ်သော ဗီဒီယိုကို ဖန်တီးပေးသည်.',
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
    title: 'အသံဖိုင် အရွယ်အစား လျှော့ချခြင်း',
    description: 'Bitrate အမျိုးမျိုးကို အသုံးပြုပြီး အသံဖိုင်အရွယ်အစားကို လျှော့ချပေးသည်.',
    templates: [
      .new(
        title: 'အသံဖိုင်ကို 128k ဖြင့် ချုံ့ခြင်း',
        commands: [
          .custom(
            title: 'အသံဖိုင်ကို 128k ဖြင့် ချုံ့ခြင်း',
            args: '-c:a libmp3lame -b:a 128k',
            desc: 'အသံကို MP3 128 kbps ဖြင့် ချုံ့ပေးသည်.',
            example: 'ffmpeg -i input.mp3 -c:a libmp3lame -b:a 128k output.mp3',
          ),
        ],
      ),
      .new(
        title: 'အသံဖိုင်ကို 96k ဖြင့် ချုံ့ခြင်း',
        commands: [
          .custom(
            title: 'အသံဖိုင်ကို 96k ဖြင့် ချုံ့ခြင်း',
            args: '-c:a libmp3lame -b:a 96k',
            desc: 'အသံကို MP3 96 kbps ဖြင့် ချုံ့ပေးသည်.',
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
    title: 'ဗီဒီယို တည်းဖြတ်ခြင်း',
    description: 'ဗီဒီယိုများကို အပိုင်းဖြတ်ခြင်း၊ အရွယ်အစားပြောင်းခြင်း၊ လှည့်ခြင်းနှင့် ပြင်ဆင်ခြင်းများ ပြုလုပ်ပေးသည်.',
    templates: [
      .new(
        title: 'ဗီဒီယို အပိုင်းဖြတ်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယို အပိုင်းဖြတ်ခြင်း',
            args: '-ss 00:00:10 -to 00:00:30 -c copy',
            desc: 'ဗီဒီယို၏ ၁၀ စက္ကန့်မှ ၃၀ စက္ကန့်အတွင်းကို ဖြတ်ယူပေးသည်.',
            example: 'ffmpeg -i input.mp4 -ss 00:00:10 -to 00:00:30 -c copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုကို တိကျစွာ အပိုင်းဖြတ်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုကို တိကျစွာ အပိုင်းဖြတ်ခြင်း',
            args: '-ss 00:00:10 -to 00:00:30 -c:v libx264 -c:a aac',
            desc: 'ဗီဒီယိုကို ပြန်လည်ကုဒ်ပြောင်းပြီး အချိန်တိကျစွာ ဖြတ်ယူပေးသည်.',
            example: 'ffmpeg -i input.mp4 -ss 00:00:10 -to 00:00:30 -c:v libx264 -c:a aac output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုအရွယ်အစား 1080p ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုအရွယ်အစား 1080p ပြောင်းခြင်း',
            args: '-vf scale=-2:1080 -c:a copy',
            desc: 'ဗီဒီယိုအမြင့်ကို 1080p အဖြစ် ပြောင်းပေးသည်.',
            example:
                'ffmpeg -i input.mp4 -vf scale=-2:1080 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုအရွယ်အစား 720p ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုအရွယ်အစား 720p ပြောင်းခြင်း',
            args: '-vf scale=-2:720 -c:a copy',
            desc: 'ဗီဒီယိုအမြင့်ကို 720p အဖြစ် ပြောင်းပေးသည်.',
            example:
                'ffmpeg -i input.mp4 -vf scale=-2:720 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုအရွယ်အစား 480p ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုအရွယ်အစား 480p ပြောင်းခြင်း',
            args: '-vf scale=-2:480 -c:a copy',
            desc: 'ဗီဒီယိုအမြင့်ကို 480p အဖြစ် ပြောင်းပေးသည်.',
            example:
                'ffmpeg -i input.mp4 -vf scale=-2:480 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုဘောင် ဖြတ်တောက်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုဘောင် ဖြတ်တောက်ခြင်း',
            args: '-vf crop=1280:720:0:0 -c:a copy',
            desc: 'ဗီဒီယိုကို 1280x720 အရွယ်အစားအတိုင်း ဖြတ်တောက်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vf crop=1280:720:0:0 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုကို ၉၀ ဒီဂရီ လှည့်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုကို ၉၀ ဒီဂရီ လှည့်ခြင်း',
            args: '-vf transpose=1 -c:a copy',
            desc: 'ဗီဒီယိုကို နာရီလက်တံလည်ရာဘက်သို့ ၉၀ ဒီဂရီ လှည့်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vf transpose=1 -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုကို အလျားလိုက် ပြောင်းပြန်လှန်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုကို အလျားလိုက် ပြောင်းပြန်လှန်ခြင်း',
            args: '-vf hflip -c:a copy',
            desc: 'ဗီဒီယိုကို ဘယ်/ညာ ပြောင်းပြန်လှန်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vf hflip -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုကို ဒေါင်လိုက် ပြောင်းပြန်လှန်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုကို ဒေါင်လိုက် ပြောင်းပြန်လှန်ခြင်း',
            args: '-vf vflip -c:a copy',
            desc: 'ဗီဒီယိုကို အပေါ်/အောက် ပြောင်းပြန်လှန်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vf vflip -c:a copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုအမြန်နှုန်း ၂ ဆ မြှင့်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုအမြန်နှုန်း ၂ ဆ မြှင့်ခြင်း',
            args: '-vf "setpts=0.5*PTS" -af atempo=2',
            desc: 'ဗီဒီယိုနှင့် အသံဖွင့်နှုန်းကို ၂ ဆ မြှင့်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vf "setpts=0.5*PTS" -af atempo=2 output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုအမြန်နှုန်း တစ်ဝက် လျှော့ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုအမြန်နှုန်း တစ်ဝက် လျှော့ခြင်း',
            args: '-vf "setpts=2*PTS" -af atempo=0.5',
            desc: 'ဗီဒီယိုနှင့် အသံဖွင့်နှုန်းကို မူလ၏ တစ်ဝက်အထိ လျှော့ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -vf "setpts=2*PTS" -af atempo=0.5 output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယိုထဲမှ အသံဖယ်ရှားခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယိုထဲမှ အသံဖယ်ရှားခြင်း',
            args: '-an -c:v copy',
            desc: 'ဗီဒီယိုထဲမှ အသံကို ဖယ်ရှားပေးသည်.',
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
    title: 'အသံဖိုင် တည်းဖြတ်ခြင်း',
    description: 'အသံဖိုင်များကို ပြင်ဆင်ခြင်း၊ အပိုင်းဖြတ်ခြင်းနှင့် ချိန်ညှိခြင်းများ ပြုလုပ်ပေးသည်.',
    templates: [
      .new(
        title: 'အသံဖိုင် အပိုင်းဖြတ်ခြင်း',
        commands: [
          .custom(
            title: 'အသံဖိုင် အပိုင်းဖြတ်ခြင်း',
            args: '-ss 00:00:10 -to 00:00:30',
            desc: 'အသံဖိုင်၏ ၁၀ စက္ကန့်မှ ၃၀ စက္ကန့်အတွင်းကို ဖြတ်ယူပေးသည်.',
            example: 'ffmpeg -i input.mp3 -ss 00:00:10 -to 00:00:30 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'အသံအတိုးအကျယ် မြှင့်ခြင်း',
        commands: [
          .custom(
            title: 'အသံအတိုးအကျယ် မြှင့်ခြင်း',
            args: '-af volume=2',
            desc: 'အသံအတိုးအကျယ်ကို ၂ ဆ မြှင့်ပေးသည်.',
            example: 'ffmpeg -i input.mp3 -af volume=2 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'အသံအတိုးအကျယ် ညှိနှိုင်းခြင်း',
        commands: [
          .custom(
            title: 'အသံအတိုးအကျယ် ညှိနှိုင်းခြင်း',
            args: '-af loudnorm',
            desc: 'အသံအတိုးအကျယ်ကို သင့်တင့်ညီမျှအောင် ညှိပေးသည်.',
            example: 'ffmpeg -i input.mp3 -af loudnorm output.mp3',
          ),
        ],
      ),
      .new(
        title: 'အသံကို တဖြည်းဖြည်း မြှင့်တင်ခြင်း',
        commands: [
          .custom(
            title: 'အသံကို တဖြည်းဖြည်း မြှင့်တင်ခြင်း',
            args: '-af afade=t=in:st=0:d=3',
            desc: 'အသံစတင်ချိန်တွင် ၃ စက္ကန့်ကြာ တဖြည်းဖြည်း ကျယ်လာစေသည်.',
            example: 'ffmpeg -i input.mp3 -af afade=t=in:st=0:d=3 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'အသံကို တဖြည်းဖြည်း လျှော့ချခြင်း',
        commands: [
          .custom(
            title: 'အသံကို တဖြည်းဖြည်း လျှော့ချခြင်း',
            args: '-af afade=t=out:st=10:d=3',
            desc: 'အသံဆုံးချိန်တွင် ၃ စက္ကန့်ကြာ တဖြည်းဖြည်း တိုးတိတ်သွားစေသည်.',
            example: 'ffmpeg -i input.mp3 -af afade=t=out:st=10:d=3 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'အသံဖွင့်နှုန်း ၂ ဆ မြှင့်ခြင်း',
        commands: [
          .custom(
            title: 'အသံဖွင့်နှုန်း ၂ ဆ မြှင့်ခြင်း',
            args: '-af atempo=2',
            desc: 'အသံဖွင့်နှုန်းကို ၂ ဆ မြှင့်ပေးသည်.',
            example: 'ffmpeg -i input.mp3 -af atempo=2 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'အသံဖွင့်နှုန်း တစ်ဝက် လျှော့ခြင်း',
        commands: [
          .custom(
            title: 'အသံဖွင့်နှုန်း တစ်ဝက် လျှော့ခြင်း',
            args: '-af atempo=0.5',
            desc: 'အသံဖွင့်နှုန်းကို မူလ၏ တစ်ဝက်အထိ လျှော့ပေးသည်.',
            example: 'ffmpeg -i input.mp3 -af atempo=0.5 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'မိုနိုအသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'မိုနိုမှ စတီရီယိုသို့ ပြောင်းခြင်း',
            args: '-af "pan=stereo|c0=c0|c1=c0" -ac 2',
            desc: 'မိုနိုအသံကို ဘယ်/ညာ အသံချန်နယ်နှစ်ခုလုံးတွင် တူညီစွာ ထုတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -ac 2 -c:v copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဘယ်ဘက်အသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ဘယ်ဘက်အသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
            args: '-af "pan=stereo|c0=c0|c1=c0"',
            desc: 'ဘယ်ဘက်အသံချန်နယ်ကို စပီကာနှစ်ဖက်လုံးတွင် တူညီစွာ ဖွင့်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -af "pan=stereo|c0=c0|c1=c0" -c:v copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ညာဘက်အသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'ညာဘက်အသံကို စတီရီယိုအဖြစ် ပြောင်းခြင်း',
            args: '-af "pan=stereo|c0=c1|c1=c1"',
            desc: 'ညာဘက်အသံချန်နယ်ကို စပီကာနှစ်ဖက်လုံးတွင် တူညီစွာ ဖွင့်ပေးသည်.',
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
    title: 'အသံချန်နယ်များ ပြင်ဆင်ခြင်း',
    description: 'မိုနို၊ စတီရီယိုနှင့် အသံချန်နယ်များစွာပါဝင်သော အသံပုံစံများကို ပြောင်းလဲပေးသည်.',
    templates: [
      .new(
        title: 'စတီရီယိုမှ မိုနိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'စတီရီယိုမှ မိုနိုသို့ ပြောင်းခြင်း',
            args: '-ac 1',
            desc: 'စတီရီယိုအသံကို မိုနိုအသံအဖြစ် ပေါင်းစပ်ပေးသည်.',
            example: 'ffmpeg -i input.mp3 -ac 1 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'မိုနိုမှ စတီရီယိုသို့ ပြောင်းခြင်း',
        commands: [
          .custom(
            title: 'မိုနိုမှ စတီရီယိုသို့ ပြောင်းခြင်း',
            args: '-ac 2',
            desc: 'မိုနိုအသံကို တူညီသော အသံချန်နယ်နှစ်ခုအဖြစ် ပြောင်းပေးသည်.',
            example: 'ffmpeg -i input.mp3 -ac 2 output.mp3',
          ),
        ],
      ),
      .new(
        title: 'ဘယ်/ညာ အသံချန်နယ်များ နေရာလဲခြင်း',
        commands: [
          .custom(
            title: 'ဘယ်/ညာ အသံချန်နယ်များ နေရာလဲခြင်း',
            args: '-af "pan=stereo|c0=c1|c1=c0"',
            desc: 'ဘယ်/ညာ အသံချန်နယ်များကို နေရာလဲပေးသည်.',
            example:
                'ffmpeg -i input.mp3 -af "pan=stereo|c0=c1|c1=c0" output.mp3',
          ),
        ],
      ),
      .new(
        title: 'ဘယ်ဘက်အသံချန်နယ် တစ်ခုတည်းကို အသုံးပြုခြင်း',
        commands: [
          .custom(
            title: 'ဘယ်ဘက်အသံချန်နယ် တစ်ခုတည်းကို အသုံးပြုခြင်း',
            args: '-af "pan=mono|c0=c0"',
            desc: 'ဘယ်ဘက်အသံချန်နယ်ကို သီးခြားထုတ်ယူပေးသည်.',
            example: 'ffmpeg -i input.mp4 -af "pan=mono|c0=c0" output.mp3',
          ),
        ],
      ),
      .new(
        title: 'ညာဘက်အသံချန်နယ် တစ်ခုတည်းကို အသုံးပြုခြင်း',
        commands: [
          .custom(
            title: 'ညာဘက်အသံချန်နယ် တစ်ခုတည်းကို အသုံးပြုခြင်း',
            args: '-af "pan=mono|c0=c1"',
            desc: 'ညာဘက်အသံချန်နယ်ကို သီးခြားထုတ်ယူပေးသည်.',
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
    title: 'မီတာဒေတာ စီမံခန့်ခွဲခြင်း',
    description: 'မီတာဒေတာနှင့် အခန်းခွဲအချက်အလက်များကို ကူးယူခြင်း၊ ဖယ်ရှားခြင်းနှင့် စီမံခန့်ခွဲခြင်းများ ပြုလုပ်ပေးသည်.',
    templates: [
      .new(
        title: 'မီတာဒေတာအားလုံး ဖယ်ရှားခြင်း',
        commands: [
          .custom(
            title: 'မီတာဒေတာအားလုံး ဖယ်ရှားခြင်း',
            args: '-map 0 -map_metadata -1 -c copy',
            desc: 'Media Stream များကို မဖယ်ရှားဘဲ အထွေထွေမီတာဒေတာများကို ဖယ်ရှားပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -map_metadata -1 -c copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'မူရင်းမီတာဒေတာကို ကူးယူခြင်း',
        commands: [
          .custom(
            title: 'မူရင်းမီတာဒေတာကို ကူးယူခြင်း',
            args: '-map 0 -map_metadata 0 -c copy',
            desc: 'မူရင်းဖိုင်ထဲရှိ မီတာဒေတာများကို တိတိကျကျ ကူးယူပေးသည်.',
            example:
                'ffmpeg -i input.mp4 -map 0 -map_metadata 0 -c copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'အခန်းခွဲအချက်အလက်များ ဖယ်ရှားခြင်း',
        commands: [
          .custom(
            title: 'အခန်းခွဲအချက်အလက်များ ဖယ်ရှားခြင်း',
            args: '-map 0 -map_chapters -1 -c copy',
            desc: 'အခြား Stream များကို ထားရှိပြီး အခန်းခွဲအချက်အလက်များကို ဖယ်ရှားပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -map_chapters -1 -c copy output.mp4',
          ),
        ],
      ),
      .new(
        title: 'မီတာဒေတာနှင့် အခန်းခွဲများ ဖယ်ရှားခြင်း',
        commands: [
          .custom(
            title: 'မီတာဒေတာနှင့် အခန်းခွဲများ ဖယ်ရှားခြင်း',
            args: '-map 0 -map_metadata -1 -map_chapters -1 -c copy',
            desc: 'အထွေထွေမီတာဒေတာနှင့် အခန်းခွဲအချက်အလက်များကို ဖယ်ရှားပေးသည်.',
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
    title: 'အသံ/ဗီဒီယို Stream အချက်အလက် ပြင်ဆင်ခြင်း',
    description: 'အသံနှင့် ဗီဒီယို Stream များ၏ မီတာဒေတာကို ပြင်ဆင်ပေးသည်.',
    templates: [
      .new(
        title: 'အသံဘာသာစကားကို အင်္ဂလိပ် သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'အသံဘာသာစကားကို အင်္ဂလိပ် သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata:s:a:0 language=eng',
            desc: 'ပထမဆုံး Audio Stream ၏ ဘာသာစကားကို အင်္ဂလိပ်ဟု သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata:s:a:0 language=eng output.mp4',
          ),
        ],
      ),
      .new(
        title: 'အသံဘာသာစကားကို မြန်မာ သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'အသံဘာသာစကားကို မြန်မာ သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata:s:a:0 language=mya',
            desc: 'ပထမဆုံး Audio Stream ၏ ဘာသာစကားကို မြန်မာဟု သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata:s:a:0 language=mya output.mp4',
          ),
        ],
      ),
      .new(
        title: 'အသံ Track ခေါင်းစဉ် သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'အသံ Track ခေါင်းစဉ် သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata:s:a:0 title=MainAudio',
            desc: 'ပထမဆုံး Audio Stream ၏ ခေါင်းစဉ်ကို သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata:s:a:0 title=MainAudio output.mp4',
          ),
        ],
      ),
      .new(
        title: 'ဗီဒီယို Stream ခေါင်းစဉ် သတ်မှတ်ခြင်း',
        commands: [
          .custom(
            title: 'ဗီဒီယို Stream ခေါင်းစဉ် သတ်မှတ်ခြင်း',
            args: '-map 0 -c copy -metadata:s:v:0 title=MainVideo',
            desc: 'ပထမဆုံး Video Stream ၏ ခေါင်းစဉ်ကို သတ်မှတ်ပေးသည်.',
            example: 'ffmpeg -i input.mp4 -map 0 -c copy -metadata:s:v:0 title=MainVideo output.mp4',
          ),
        ],
      ),
    ],
  ),

  ///
];
