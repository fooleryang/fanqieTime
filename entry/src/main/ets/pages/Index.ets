
import { mediaquery, window } from '@kit.ArkUI';
import { TimeAndWeek, TimeUtil } from "../utils/TimeUtil";
import { TimeFlip } from '../view/TimeFlip';
import { WindowViewSetting } from '../model/WindowViewSetting';
import { WindowSizeUtil } from '../utils/WindowSizeUtil';
import { router } from '@kit.ArkUI';
import { DatabaseManager } from '../databaseSetting/DatabaseManager';
import { ValuesBucket } from '@kit.ArkData';


@Entry
@Component
struct Index {

  // 横屏
  @State horizontalFlag: boolean = true;


  @State timeAndWeek :TimeAndWeek  = TimeUtil.getTimeAndWeek(new Date());
  @State timeArray: number[] = TimeUtil.getTimeArray(new Date());
  private timerId: number = -1;

  @StorageLink('winWidth') winWidth: number = 1260;
  @StorageLink('winHeight') winHeight: number = 2224;

  @State windowViewSetting:WindowViewSetting = new WindowViewSetting()
  @State fontSize:number = this.windowViewSetting.fontSize;
  @State timeSpanFontSize:number = this.windowViewSetting.timeSpanFontSize;
  @State timeSpanFontColor:string = this.windowViewSetting.timeSpanFontColor;
  @State fontColor:string = this.windowViewSetting.fontColor
  @State backGroundColor:string = this.windowViewSetting.backGroundColor
  @State lineColor:string = this.windowViewSetting.lineColor
  @State viewHeight:number = this.windowViewSetting.viewHeight
  @State viewWidth:number = this.windowViewSetting.viewWidth
  @State showSecond:boolean = this.windowViewSetting.showSecond

  @State showBottom:boolean = false;

  pageInfos: NavPathStack = new NavPathStack();


    // 当设备横屏时条件成立
  listener:mediaquery.MediaQueryListener = this.getUIContext().getMediaQuery().matchMediaSync('(orientation: landscape)');
  // 当满足媒体查询条件时，触发回调
  onPortrait(mediaQueryResult:mediaquery.MediaQueryResult) {
    if (mediaQueryResult.matches as boolean) { // 若设备为横屏状态，更改相应的页面布局
      this.horizontalFlag = true
      console.log("heng",this.winWidth,this.winHeight)
    } else {
      this.horizontalFlag = false

      console.log("shu",this.winWidth,this.winHeight)
    }
    this.getWindowProperties()
    this.checkWindowView()
  }
  aboutToAppear() {

    this.listener.on('change', (mediaQueryResult: mediaquery.MediaQueryResult) => {
      this.onPortrait(mediaQueryResult)
    });
    this.checkWindowView()

    this.headerInit()
  }
  // 获取窗口对象
  async getWindowProperties(){
    let windowClass = await window.getLastWindow(getContext());
    // 获取窗口属性
    let properties = windowClass.getWindowProperties();
    // 获取窗口宽高
    console.log("width ",properties.windowRect.width,properties.windowRect.height);

  }
  onPageShow(): void {
    if (this.timerId !== -1) {
      return;
    }
    this.timeArray = TimeUtil.getTimeArray(new Date());
    this.timerId = setInterval(() => {
      this.timeArray = TimeUtil.getTimeArray(new Date());
    }, 1000);
  }

  onPageHide(): void {
    this.stopClock();
  }

  private stopClock(): void {
    if (this.timerId !== -1) {
      clearInterval(this.timerId);
      this.timerId = -1;
    }
  }

  aboutToDisappear() {
    this.stopClock();
    // 解绑listener中注册的回调函数
    this.listener.off('change');
  }

  headerInit = () => {
    this.timeAndWeek = TimeUtil.getTimeAndWeek(new Date())
  }

  //检测屏幕宽高，设置字体大小
  checkWindowView = ()=>{
    const font = WindowSizeUtil.setFontSizeByWindowsSize(this.winWidth,this.horizontalFlag,this.showSecond);
    this.fontSize = font.fontSize
    this.timeSpanFontSize = font.otherFontSize
    this.viewWidth = this.windowViewSetting.getViewWidth(font.fontSize)
    this.viewHeight = this.windowViewSetting.getViewWidth(font.fontSize)
    console.log("size:",this.fontSize,this.timeSpanFontSize)
  }

  routerPush(url:string): void {
  router.pushUrl({
    url: url // 目标url
  }, router.RouterMode.Standard, (err) => {
    if (err) {
      console.error(`Invoke pushUrl failed, code is ${err.code}, message is ${err.message}`);
      return;
    }
    console.info('Invoke pushUrl succeeded.');
  });
}


insertDate(){

  const valBucket: ValuesBucket = {
    'title': "番茄钟example",
    'type': 1,
    'startTime': "2024-12-19 12:21:00",
    'duration': 60,
  }


}

  build() {
    GridRow() {

      // header
      GridCol({ span: { sm: 12 } }) {
        Column() {
          Row({space:20}){

            Row(){
              Button({ type: ButtonType.Circle, stateEffect: false }){
                Image($r('app.media.fanqieshijian'))
                  .width(30).height(30)
                  .fillColor(Color.White)
              }
              .width(50)
              .height(50)
              .margin({
                left:20
              })
              .shadow({radius: 10})
              .backgroundColor(Color.Gray)
              .opacity(0.5)
              .onClick(() => {
                // 需要执行的操作
                this.routerPush("pages/Tomato")
              })
            }
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列

            Row(){
              Button({ type: ButtonType.Circle, stateEffect: false }){
                Image($r('app.media.fanqieshijian'))
                  .width(30).height(30)
                  .fillColor(Color.White)
              }
              .width(50)
              .height(50)
              .margin({
                right:20
              })
              .shadow({radius: 10})
              .backgroundColor(Color.Gray)
              .opacity(0.5)
              .onClick(() => {
                // 需要执行的操作
                this.insertDate()
              })
            }
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列


          }
          .justifyContent(FlexAlign.SpaceBetween)  // 在两端分布
          .alignItems(VerticalAlign.Center)
          .width("100%")
          .visibility(this.showBottom?Visibility.Visible:Visibility.Hidden)
          .animation({
            duration: 300,
          })


          Text(this.timeAndWeek.year +'年' + this.timeAndWeek.month + '月' + this.timeAndWeek.day
          + ' ' + TimeUtil.getWeekNameByNumber(this.timeAndWeek.week))
            .width('100%')
            .fontSize(this.timeSpanFontSize)
            .fontColor(this.windowViewSetting.timeSpanFontColor)
            .textAlign(TextAlign.Center)

        }
        .height("100%")
        .alignItems(HorizontalAlign.Start)
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .height(this.horizontalFlag?"20%":"20%")

      // main
      GridCol({ span: { sm: 12 } }) {
        GridRow() {
          GridCol({ span: { sm: 12 } }) {
            Row() {
              TimeFlip({horizontalFlag:this.horizontalFlag,
                timeArray:this.timeArray,
                windowViewSetting:this.windowViewSetting,
                fontSize:this.fontSize,
                fontColor:this.fontColor,
                backGroundColor:this.backGroundColor,
                lineColor:this.lineColor,
                viewHeight:this.viewHeight,
                viewWidth:this.viewWidth,
                showSecond:this.showSecond})
                .width("100%")
                .alignSelf(ItemAlign.Center)
            }
            .justifyContent(FlexAlign.Center)
            .alignItems(VerticalAlign.Center)
            .height("100%").width("100%")
          }
        }
      }
      .height(this.horizontalFlag?"60%":"60%").width("100%")

      //footer
      GridCol({ span: { sm: 12 } }) {
        Column() {

          Text('你要悄悄拔尖，然后惊艳所有人')
            .fontSize(this.timeSpanFontSize)
            .width('100%').textAlign(TextAlign.Center)
            .fontColor(this.windowViewSetting.timeSpanFontColor)

          Row({space:20}){
            Row(){
              Button({ type: ButtonType.Circle, stateEffect: false }){
                Image($r('app.media.fanqieshijian'))
                  .width(30).height(30)
                  .fillColor(Color.White)
              }
              .width(50)
              .height(50)
              .margin({
                left:20
              })
              .shadow({radius: 10})
              .backgroundColor(Color.Gray)
              .opacity(0.5)
              .onClick(() => {
                // 需要执行的操作
              })
            }
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列

            Row(){
              Button({ type: ButtonType.Circle, stateEffect: false }){
                Image($r('app.media.fanqieshijian'))
                  .width(30).height(30)
                  .fillColor(Color.White)
              }
              .width(50)
              .height(50)
              .margin({
                right:20
              })
              .shadow({radius: 10})
              .backgroundColor(Color.Gray)
              .opacity(0.5)
              .onClick(() => {
                // 需要执行的操作
              })
            }
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列

          }
          .justifyContent(FlexAlign.SpaceBetween)  // 在两端分布
          .alignItems(VerticalAlign.Center)
          .width("100%")
          .visibility(this.showBottom?Visibility.Visible:Visibility.Hidden)
          .animation({
            duration: 300,
          })


        }
        .height("100%")
        .alignItems(HorizontalAlign.Start)
        .justifyContent(FlexAlign.Start)
      }
      .height(this.horizontalFlag?"20%":"20%").margin(0).padding(0)


    }
    .width('100%').height('100%')
    .margin(0).padding(0)
    .backgroundColor(this.windowViewSetting.mainBackGroundColor)
    .onClick(()=>{
      this.showBottom = !this.showBottom
    })

  }
}

