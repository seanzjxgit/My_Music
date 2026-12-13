import { media } from '@kit.MediaKit'
import { GlobalMusic } from '../models/globalMusic'
import { SongItemType } from '../models/music'
import { AppStorageV2 } from '@kit.ArkUI'

class AvPlayerManager {
  player: media.AVPlayer | null = null

  currentSong: GlobalMusic = AppStorageV2.connect(GlobalMusic, 'SONG_KEY', () => new GlobalMusic())!

  async init () {
    if (!this.player) {
      this.player = await media.createAVPlayer()
    }

    this.player.on('stateChange',(state) => {
      if (state === 'initialized') {
        this.player?.prepare()
      } else if (state === 'prepared') {
        this.player?.play()
      }
    })

    //时间变化
    this.player.on('durationUpdate', (duration) => {
      this.currentSong.duration = duration
    })
    this.player.on('timeUpdate', (time) => {
      this.currentSong.time = time
    })
  }

  singPlay (song: SongItemType) {
    this.player!.url = song.url
    this.currentSong.img = song.img
  }

  seekPlay(value: number){
    this.player?.seek(value)
  }
}


export const playerManager: AvPlayerManager = new AvPlayerManager()