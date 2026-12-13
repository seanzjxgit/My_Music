interface recommendDailyType {
  img: string // 图片
  title: string // 简介文字
  type: string // 标题文字
  top: string // 标题背景色
  bottom: string //简介背景色
}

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

  //每日推荐数据
  dailyRecommend: recommendDailyType[] = [
    {
      img: 'http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/recommend1.png',
      title: '每日推荐 | 今天从《不得不爱听起》 | 私人雷达',
      type: '每日推荐',
      top: '#660000',
      bottom: '#382e2f'
    },
    {
      img: 'http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/recommend2.png',
      title: '私人漫游 | 今天从《降临》 | 私人雷达',
      type: '私人漫游',
      top: '#61464F',
      bottom: '#382e2f'
    },
    {
      img: 'http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/recommend3.png',
      title: '从《刚好遇见你》开启漫游',
      type: '华语流行',
      top: '#613519',
      bottom: '#382e2f'
    },
    {
      img: 'http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/recommend4.png',
      title: '每日推荐 | 今天从《不得不爱听起》 | 私人雷达',
      type: '每日推荐',
      top: '#382e2f',
      bottom: '#382e2f'
    }
  ]

  @Builder
  titleBuilder (title: string) {
    Row() {
      Text(title)
        .fontColor('#fff')
        .fontWeight(700)
        .layoutWeight(1)
      Image($r('app.media.ic_more'))
        .width(22)
        .fillColor('#fff')
    }
    .width('100%')
    .height(40)
  }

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

      //每日推荐区域
      this.titleBuilder('每日推荐')
      List() {
        ForEach(this.dailyRecommend,(item: recommendDailyType) =>{
          ListItem() {
            Column() {
              Text(item.type)
                .width('100%')
                .height(40)
                .backgroundColor(item.top)
                .padding({left: 5})
                .fontSize(14)
                .fontColor('#fff')
              Image(item.img)
                .width('100%')
              Text(item.title)
                .width('100%')
                .backgroundColor(item.bottom)
                .padding(5)
                .fontSize(14)
                .fontColor('#fff')
                .maxLines(2)
                .textOverflow({overflow: TextOverflow.Ellipsis}) // 文本溢出显示方式
            }
              .width('40%')
              // .height(200)
              // .backgroundColor(Color.Pink)
              .border({radius: 10})
              .margin({right:10})
              .clip(true) //裁剪
          }
        })
      }
      .listDirection(Axis.Horizontal)

    }
      .width('100%')
      .height('100%')
      .padding({left: 10, right: 10, top: 5, bottom: 5})
  }
}