@Component
//导出  别的组件才能导入使用
export struct Recommend {
  /*
   * 网络权限配置参考文档
   * https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/declare-permissions
   * */
  swiperList: string[] = [
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner1.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner2.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner3.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner4.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner5.png",
  ]

  build() {
    Column({space: 10}) {
      //搜索区域
      Row() {
        Image($r('app.media.ic_search'))
          .width(22)
          .fillColor('#817D83')
        TextInput({placeholder: '收藏单曲 ❤️'})
          .placeholderColor('#817D83')
          .padding({left: 5})
          .fontColor('#999')
          .layoutWeight(1)
        Image($r('app.media.ic_code'))
          .width(22)
          .fillColor('#817D83')
      }
        .width('100%')
        .backgroundColor('#2D2B29')
        .border({radius: 20})
        .padding({left: 8, right: 8})

      //轮播图区域
      Swiper() {
        ForEach(this.swiperList, (item: string) => {
          Image(item)
            .width('100%')
            .border({radius: 10})
        })
      }
        .autoPlay(true)
    }
      .width('100%')
      .height('100%')
      .padding({left: 10, right: 10, top: 5, bottom: 5})
  }
}