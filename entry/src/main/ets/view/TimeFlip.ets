
import { WindowViewSetting } from '../model/WindowViewSetting';
import { TimeUtil } from '../utils/TimeUtil';
import { TimeCard } from '../view/TimeCard'

@Component
export struct TimeFlip {

  @Prop windowViewSetting:WindowViewSetting;
  @State timeArray:number[] = []
  @Prop horizontalFlag:boolean = true
  @Prop fontSize:number;
  @Prop fontColor:string;
  @Prop backGroundColor:string;
  @Prop lineColor:string;
  @Prop viewHeight:number;
  @Prop viewWidth:number;
  @Prop showSecond:boolean;

  aboutToAppear() {
    this.updateTime()
    this.setupTimer()
  }
  updateTime = () => {
    this.timeArray = TimeUtil.getTimeArray(new Date())
  }
  // 每1000毫秒执行一次
  setupTimer = () => {
    setInterval(() => {
      this.updateTime()
    }, 1000);

  }

  build() {
    Row(){
      Row(){
        TimeCard({windowViewSetting: this.windowViewSetting,numPro:this.timeArray[0],
          fontSize:this.fontSize,
          fontColor:this.fontColor,
          backGroundColor:this.backGroundColor,
          lineColor:this.lineColor,
          viewHeight:this.viewHeight,
          viewWidth:this.viewWidth})
          .borderRadius({
            topLeft:this.windowViewSetting.borderRadius,
            bottomLeft:this.windowViewSetting.borderRadius
          })
          .clip(true)
        TimeCard({windowViewSetting: this.windowViewSetting,numPro:this.timeArray[1],
          fontSize:this.fontSize,
          fontColor:this.fontColor,
          backGroundColor:this.backGroundColor,
          lineColor:this.lineColor,
          viewHeight:this.viewHeight,
          viewWidth:this.viewWidth})
          .borderRadius({
            topRight:this.windowViewSetting.borderRadius,
            bottomRight:this.windowViewSetting.borderRadius
          })
          .clip(true)
      }.padding({
        left: 10
      })

      Row({space:1}){
        Text(":")
          .fontSize(this.windowViewSetting.fontSize)
          .fontColor(this.windowViewSetting.fontColor)
          .textAlign(TextAlign.Center)
      }
      .justifyContent(FlexAlign.Center)
      .alignItems(VerticalAlign.Center)

      Row(){
        TimeCard({windowViewSetting: this.windowViewSetting,numPro:this.timeArray[2],
          fontSize:this.fontSize,
          fontColor:this.fontColor,
          backGroundColor:this.backGroundColor,
          lineColor:this.lineColor,
          viewHeight:this.viewHeight,
          viewWidth:this.viewWidth})
          .borderRadius({
            topLeft:this.windowViewSetting.borderRadius,
            bottomLeft:this.windowViewSetting.borderRadius
          })
          .clip(true)
        TimeCard({windowViewSetting: this.windowViewSetting,numPro:this.timeArray[3],
          fontSize:this.fontSize,
          fontColor:this.fontColor,
          backGroundColor:this.backGroundColor,
          lineColor:this.lineColor,
          viewHeight:this.viewHeight,
          viewWidth:this.viewWidth})
          .borderRadius({
            topRight:this.windowViewSetting.borderRadius,
            bottomRight:this.windowViewSetting.borderRadius
          })
          .clip(true)
      }


      if(this.showSecond){
        Row({space:1}){
          Text(":")
            .fontSize(this.windowViewSetting.fontSize)
            .fontColor(this.windowViewSetting.fontColor)
            .textAlign(TextAlign.Center)
            .margin({
              top: -5
            })
        }
        Row(){
          TimeCard({windowViewSetting: this.windowViewSetting,numPro:this.timeArray[4],
            fontSize:this.fontSize,
            fontColor:this.fontColor,
            backGroundColor:this.backGroundColor,
            lineColor:this.lineColor,
            viewHeight:this.viewHeight,
            viewWidth:this.viewWidth})
            .borderRadius({
              topLeft:this.windowViewSetting.borderRadius,
              bottomLeft:this.windowViewSetting.borderRadius
            })
            .clip(true)
          TimeCard({windowViewSetting: this.windowViewSetting,numPro:this.timeArray[5],
            fontSize:this.fontSize,
            fontColor:this.fontColor,
            backGroundColor:this.backGroundColor,
            lineColor:this.lineColor,
            viewHeight:this.viewHeight,
            viewWidth:this.viewWidth})
            .borderRadius({
              topRight:this.windowViewSetting.borderRadius,
              bottomRight:this.windowViewSetting.borderRadius
            })
            .clip(true)
        }.padding({
          right: 10
        })
      }
    }
    .width("100%")
    .alignItems(VerticalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }
}



