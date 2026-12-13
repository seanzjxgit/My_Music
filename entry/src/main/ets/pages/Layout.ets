interface TabClass {
  text: string
  icon: ResourceStr
}


@Builder
export function LayoutBuilder() {
   Layout()
}



@Component
struct Layout {
  pathStack: NavPathStack = new NavPathStack()
  tabData: TabClass[] = [
    {text: '推荐',icon: $r('app.media.ic_recommend')},
    {text: '发现',icon: $r('app.media.ic_find')},
    {text: '动态',icon: $r('app.media.ic_moment')},
    {text: '我的',icon: $r('app.media.ic_mine')}
  ]

  @Builder tabBuilder (item: TabClass) {
      Column({ space: 5}) {
        Image(item.icon)
          .width(24)
          .fillColor('#63AAAA')
        Text(item.text)
          .fontSize(14)
          .fontColor('#63AAAA')
      }
  }

  build() {
    NavDestination(){
      Tabs({ barPosition: BarPosition.End}) {
        ForEach(this.tabData, (item: TabClass, index: number) => {
          TabContent() {
            Text('内容')
          }
          .tabBar(this.tabBuilder(item))  // 自定义导航栏  + @Builder
          .backgroundColor('#131215')
          .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
        })
      }
      .backgroundColor('#3B3F42')
      .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
    }
    // .title('布局页')
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }
}