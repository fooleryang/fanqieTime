import { TimeStatus } from "../model/TimeStatus";
import { WindowViewSetting } from "../model/WindowViewSetting";
import { TimeUtil } from "../utils/TimeUtil";
import { TimeCard } from "./TimeCard";

@Component
export struct TimeTomato{



  //正计时器，或者倒计时
  @Link @Watch('onForwardChange') isForward:boolean;

  @Link @Watch('onTimeStatusChange') timeStatus:TimeStatus;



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
  @State showHours:boolean = true;
  @State showMini:boolean = true;

  //默认时长，单位秒
  storageTime:number = 10
  @Prop tomatoTime:number = 10
  @Prop restingTime:number = 10


  //需要计算的时间
  @State allTime:number = this.storageTime

  @State timerId:number = 0;



  aboutToAppear() {
    this.init()
  }

  onTimeStatusChange(){
    switch (this.timeStatus){
      case TimeStatus.Initial:
        this.storageTime = this.tomatoTime
        this.init();
        break;
      case TimeStatus.Running:
        this.setupTimer();
        break;
      case TimeStatus.Pause:
        clearInterval(this.timerId)
        break;
      case TimeStatus.Success:
        this.init();
        break;
      case TimeStatus.Resting:
        this.storageTime = this.restingTime
        this.init();
        this.setupTimer();
    }
  }



  //todo 但正在计时时修改，需要完善逻辑
  onForwardChange(){
    this.init()
  }

  init(){
    // 根据需要计算的时间来是否展示小时
    console.log("storageTime:",this.storageTime)
    const timeArray = TimeUtil.getTimeArrayBySecond(this.storageTime)
    if(timeArray[0] == 0 && timeArray[1] == 0){
      this.showHours = false
    }
    if(this.isForward){
      this.allTime = 0
      this.timeArray = [0,0,0,0,0,0]
    }else{
      this.allTime = this.storageTime
      this.timeArray = timeArray
    }
  }

  updateTime = () => {
    if(this.isForward){
      this.timeArray = TimeUtil.getTimeArrayBySecond(++this.allTime)
      if(this.timeArray[0] !== 0 || this.timeArray[1] !== 0){
        this.showHours = true
      }

    }else{
      this.timeArray = TimeUtil.getTimeArrayBySecond(--this.allTime)
      if(this.allTime <= 0){
        clearInterval(this.timerId);
        this.timeStatus = TimeStatus.Success
      }
    }

  }



  setupTimer = () => {
    this.updateTime()
    this.timerId = setInterval(() => {
      this.updateTime()
    }, 1000);
  }

  build() {
    Row({space:20}){
      if(this.showHours){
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
        }
      }

      if(this.showMini){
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
      }

      if(this.showSecond){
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
        }
      }
    }
    .width("100%")
    .alignItems(VerticalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }


}