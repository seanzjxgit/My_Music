import { SongItemType } from "./music"

@ObservedV2
export class GlobalMusic {
  @Trace img: string =""
  @Trace name: string = ""
  @Trace author: string = ""
  @Trace url: string = ""
  @Trace time: number = 0
  @Trace duration: number = 0

  //歌单列表
  @Trace playIndex: number = 0 //当前播放的索引
  @Trace playList: SongItemType[] = [] //播放列表

  //播放和暂停
  @Trace isPlay: boolean = false

  //播放模式
  @Trace playMode: 'auto' | 'random' | 'repeat' = 'auto'

  //重置数据
  reset () {
    this.img = ''
    this.name = ''
    this.author = ''
    this.url = ''
    this.time = 0
    this.duration = 0
    this.playIndex = 0
    this.playList = []
    this.isPlay = false
    this.playMode = 'auto'
  }

}