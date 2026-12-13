//跳转页面入口函数
@Builder
export function StartBuilder() {
  Start()
}


@Component
struct Start {
  pageStack: NavPathStack = new NavPathStack()
  // 过三秒自动跳转    start页面打开  计时开始 3秒跳转
  aboutToAppear(): void {
    setTimeout(() => {
      this.pageStack.replacePathByName("Layout",null,false)
    },3000) //时间单位为毫秒
  }

  build() {
    NavDestination(){
      // Button('点击跳到布局页')
      //   .onClick(()=>{
      //     this.pathStack.pushPathByName("Layout",null,false);
      //   })
      Stack({ alignContent: Alignment.TopEnd }){
        Image($r('app.media.ad'))
          .width('100%')
          .height('100%')
          .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
        Button('跳过')
          .backgroundColor(Color.Grey)
          .margin(15)
          .onClick(() => {
            this.pageStack.replacePathByName("Layout",null,false)
          })
      }
    }
    // .title('广告页')
    .onReady((context: NavDestinationContext) => {
      this.pageStack = context.pathStack
    })
  }
}