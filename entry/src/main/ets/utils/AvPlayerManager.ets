import { media } from '@kit.MediaKit'
import { GlobalMusic } from '../models/globalMusic'
import { SongItemType } from '../models/music'
import { AppStorageV2 } from '@kit.ArkUI'
import { sessionManager } from './AvSessionManager'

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
        this.currentSong.isPlay = true
      } else if (state === 'completed') {
        this.nextPlay(true)
      } else if (state === 'released') {
        this.currentSong.reset()
      }
    })

    //时间变化
    this.player.on('durationUpdate', (duration) => {
      this.currentSong.duration = duration
      sessionManager.setAVMetadata(this.currentSong.playList[this.currentSong.playIndex])
    })
    this.player.on('timeUpdate', (time) => {
      this.currentSong.time = time
      sessionManager.setAVPlayBackState()
    })
  }

  // singPlay (song: SongItemType) {
  //   this.player!.url = song.url
  //   this.currentSong.img = song.img
  // }

  singPlay (song: SongItemType) {
    //申请长时任务
    sessionManager.startBackgroundTask()
    sessionManager.setAVPlayBackState()
    const inList = this.currentSong.playList.some(item => item.id === song.id)
    if (inList) {
      //在列表里面
      if(this.currentSong.url === song.url) {
        this.player?.play()
        this.currentSong.isPlay = true
      } else {
        this.currentSong.playIndex = this.currentSong.playList.findIndex(item => item.id === song.id)

        // 切歌
        this.changeSong()
      }
    } else {
      this.currentSong.playList.unshift(song)
      this.currentSong.playIndex = 0
      // 切歌
      this.changeSong()
    }
  }

  async changeSong() {
    await this.player?.reset()
    this.currentSong.duration = 0
    this.currentSong.time = 0
    this.currentSong.img = this.currentSong.playList[this.currentSong.playIndex].img
    this.currentSong.name = this.currentSong.playList[this.currentSong.playIndex].name
    this.currentSong.author = this.currentSong.playList[this.currentSong.playIndex].author
    this.currentSong.url = this.currentSong.playList[this.currentSong.playIndex].url
    this.player!.url = this.currentSong.url
  }

  seekPlay(value: number){
    this.player?.seek(value)
  }

  paused () {
    this.player?.pause()
    this.currentSong.isPlay = false
    sessionManager.setAVPlayBackState()
  }

  prevPlay () {
    if (this.currentSong.playMode === 'random') {
      //随机
      this.currentSong.playIndex = Math.floor(Math.random() * this.currentSong.playList.length)
    } else {
      this.currentSong.playIndex--
      if (this.currentSong.playIndex < 0) {
        this.currentSong.playIndex = this.currentSong.playList.length - 1
      }
    }
    this.singPlay(this.currentSong.playList[this.currentSong.playIndex])
  }

  //下一首
  nextPlay (autoNextPlay?: boolean) {
    if (this.currentSong.playMode === 'repeat' && autoNextPlay) {
      //真的重复
      this.currentSong.playIndex = this.currentSong.playIndex
    } else if (this.currentSong.playMode === 'random') {
      //随机
      this.currentSong.playIndex = Math.floor(Math.random() * this.currentSong.playList.length)
    } else {
      // 列表
      this.currentSong.playIndex++
      if (this.currentSong.playIndex >= this.currentSong.playList.length) {
        this.currentSong.playIndex =  0
      }
    }

    this.singPlay(this.currentSong.playList[this.currentSong.playIndex])
  }

  removeSong (index: number) {
    if (index === this.currentSong.playIndex) {
      if (this.currentSong.playList.length > 1) {
        this.currentSong.playList.splice(index, 1)
        if (this.currentSong.playIndex >= this.currentSong.playList.length) {
          this.currentSong.playIndex = 0
        }
        this.singPlay(this.currentSong.playList[this.currentSong.playIndex])
      } else {
        this.player?.reset()
        this.currentSong.reset()
      }
    } else {
      if(index < this.currentSong.playIndex) {
        this.currentSong.playIndex--
      }

      this.currentSong.playList.splice(index,1)
    }
  }


  //释放播放器
  async release () {
    await this.player?.release()
  }
}


export const playerManager: AvPlayerManager = new AvPlayerManager()