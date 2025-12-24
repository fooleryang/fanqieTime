@Component
export struct RecordView{

  @Prop title:string;
  @Prop startTime:string;
  @Prop duration:number;
  @Prop fontColor:string = "#ffffff";
  @Prop backGroundColor:string = "#ff8d8b8b";
  @Prop slipButton:boolean = false;

  build() {
    Row(){
      Column(){
        Row({space:10}){
          Image($r("app.media.xiaofanqie"))
            .width(30)
            .height(30)
            .fillColor(this.fontColor)
          Text(this.title)
            .fontSize(30)
            .fontColor(this.fontColor)
        }
        .alignItems(VerticalAlign.Center)
        .justifyContent(FlexAlign.Start)
        .height("50%")

        Text(this.startTime)
          .fontSize(24)
          .fontColor(this.fontColor)
          .opacity(0.6)
          .height("50%")
      }
      .justifyContent(FlexAlign.SpaceBetween)  // 从左开始排列
      .alignItems(HorizontalAlign.Start)  // 垂直居中排列
      .height("100%")
      .margin({
        left:20
      })
      Row(){
        Text(`${this.duration}`)
          .fontSize(60)
          .fontColor(this.fontColor)
          .padding({right:5})
        Text("分钟")
          .fontSize(24)
          .fontColor(this.fontColor)
          .opacity(0.6)
      }
      .justifyContent(FlexAlign.Start)  // 从左开始排列
      .alignItems(VerticalAlign.Center)  // 垂直居中排列
      .margin({
        right:20
      })

    }
    .justifyContent(FlexAlign.SpaceBetween)  // 在两端分布
    .alignItems(VerticalAlign.Center)
    .width("100%")
    .height(100)
    .backgroundColor(this.backGroundColor)
  }
}