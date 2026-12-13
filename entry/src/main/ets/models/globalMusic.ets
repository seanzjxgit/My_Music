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

}