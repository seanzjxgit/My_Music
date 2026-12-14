@Component
export struct Mine {
  build() {
    Column() {
      // 上半部分：图片区域，占70%
      Stack({ alignContent: Alignment.Bottom }) {
        // 底层背景图片
        Image($r('app.media.bg_mine'))
          .width('100%')
          .height('100%')
          .objectFit(ImageFit.Cover)

        // 上层Logo，底部居中
        // 请将logo替换为项目中实际的图片资源名称
        Image($r('app.media.logo'))
          .width(120)
          .height(120)
          .objectFit(ImageFit.Contain)
          .margin({ bottom: 20 })
      }
      .width('100%')
      .layoutWeight(7)
    
      // 下半部分：个人介绍区域，占30%
      Column() {
        // 第一行：软件名称
        Text('My Music')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .width('100%')
          .textAlign(TextAlign.Center)
    
        // 第二行：用户基本信息
        Text('seanzjx')
          .fontSize(17)
          .fontColor(Color.White)
          .margin({ top: 12 })
    
        // 第三行：账户信息
        Row() {
          Column() {
            Text('128')
              .fontSize(20)
              .fontColor(Color.White)
            Text('关注')
              .fontSize(14)
              .fontColor(Color.White)
          }
    
          Column() {
            Text('256')
              .fontSize(20)
              .fontColor(Color.White)
            Text('粉丝')
              .fontSize(14)
              .fontColor(Color.White)
          }
    
          Column() {
            Text('1024')
              .fontSize(20)
              .fontColor(Color.White)
            Text('点赞')
              .fontSize(14)
              .fontColor(Color.White)
          }
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceEvenly)
        .margin({ top: 18 })
      }
      .width('100%')
      .layoutWeight(3)
      .justifyContent(FlexAlign.Center)
    }
    .width('100%')
    .height('100%')

  }
}