
import { mediaquery, promptAction, window } from '@kit.ArkUI';
import { TimeAndWeek, TimeUtil } from "../utils/TimeUtil";
import { TimeFlip } from '../view/TimeFlip';
import { WindowViewSetting } from '../model/WindowViewSetting';
import { WindowSizeUtil } from '../utils/WindowSizeUtil';
import { router } from '@kit.ArkUI';
import { TimeTomato } from '../view/TimeTomato';
import { TimeStatus } from '../model/TimeStatus';


@Entry
@Component
struct Tomato {

  // 横屏
  @State horizontalFlag: boolean = true;


  @State timeAndWeek :TimeAndWeek  = TimeUtil.getTimeAndWeek(new Date());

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


  @State selectedIndex: number = 0;
  @State isForward:boolean = this.selectedIndex==0?false:true;

  //运行状态
  @State @Watch("onTimeStatusChange") timeStatus:TimeStatus = TimeStatus.Initial

  @State intoResting:boolean = false; //false为取消，true为休息确认
  @State tips:string= '';//专注中，休息，暂停
  @State storageTime:number = 10; // 倒计时时间 秒
  @State restingTime:number = 5; //休息时间 秒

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
  aboutToDisappear() {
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



  @Builder
  customDialogComponent() {
    customDialogBuilder(this.windowViewSetting,
      ()=>{
        //确认按钮点击
        this.statusChange('resting')
        console.log("确认")
      },
      ()=>{
        //取消按钮点击
        this.intoResting = false
        console.log("xiqiao")
      })

  }
  onTimeStatusChange(){
    //检测到执行完成
    if(this.timeStatus == TimeStatus.Success){
      if(this.intoResting){
        //休息完成
        this.statusChange('reset')

      }else{
        //正常完成
        //todo 增加完成记录
        this.showDialog()

      }

    }
  }

  showDialog(){
    promptAction.openCustomDialog({
      builder: () => {
        this.customDialogComponent()
      },
      keyboardAvoidMode: KeyboardAvoidMode.NONE,
      showInSubWindow: true,
      offset: { dx: 5, dy: 5 },
      backgroundColor: this.windowViewSetting.mainBackGroundColor,
      cornerRadius: 20,
      width: 350,
      height: 220,
      shadow: ({
        radius: 20,
        color: this.windowViewSetting.backGroundColor,
        offsetX: 1,
        offsetY: 1
      }),
      }).then((dialogId: number) => {
      customDialogId = dialogId
      console.log("then");
    })
  }

  // 按钮点击时切换正计时和倒计时
  private onButtonClick(index: number) {
    if(this.timeStatus == TimeStatus.Running){
      //todo 正在计时中
    }
    this.timeStatus = TimeStatus.Initial
    this.selectedIndex = index;
    this.isForward = this.selectedIndex==0?false:true
  }


  statusChange(value:string){
    switch (value){
      //暂停按钮点击
      case "stop":
        this.timeStatus = TimeStatus.Pause
        this.tips = "暂停";
        break;
      //继续按钮点击
      case "continue":
        this.timeStatus = TimeStatus.Running
        this.tips = "专注中";
        break;
      //开始按钮点击
      case "start":
        this.timeStatus = TimeStatus.Running
        this.tips = this.intoResting?"休息中":"专注中";
        break;
      //重置按钮点击
      case "reset":
        this.timeStatus = TimeStatus.Initial;
        this.intoResting = false;
        this.tips = "";
        break;
      case 'resting':
        this.tips = "休息中"
        this.intoResting = true;
        this.timeStatus = TimeStatus.Resting;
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
                Image($r('app.media.fanhui5'))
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
                this.routerPush("pages/Index")
              })
            }
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列
            .visibility(this.showBottom?Visibility.Visible:Visibility.Hidden)
            .animation({
              duration: 300,
            })

            //中间按钮
            Row(){
              // 高亮背景滑动效果
              Stack() {
                // 高亮背景
                Row()
                  .backgroundColor("#ffa9a9a0")
                  .width('50%')
                  .height('100%')
                  .position({ x: this.selectedIndex === 0 ? 0 : '50%' }) // 位置切换
                  .animation({ duration: 300 }) // 动画效果
                  .borderRadius(8)
                // 按钮层
                Row() {
                  Button('番茄钟')
                    .onClick(() => this.onButtonClick(0))
                    .width('50%')
                    .height(50)
                    .backgroundColor(Color.Transparent)
                    .fontColor(this.fontColor)
                    .padding(5)
                    .opacity(this.selectedIndex === 0?1:0.8)
                    .animation({ duration: 200 })

                  Button('正计时')
                    .onClick(() => this.onButtonClick(1))
                    .width('50%')
                    .height(50)
                    .backgroundColor(Color.Transparent)
                    .fontColor(this.fontColor)
                    .padding(5)
                    .opacity(this.selectedIndex === 1?1:0.8)
                    .animation({ duration: 200 })

                }
              }
              .width('100%')
              .height(30)
              .backgroundColor(this.backGroundColor)
              .borderRadius(8)
              .opacity(0.8)
            }
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列
            .width(200)
            .height(30)
            .borderRadius(8)

            // 右侧设置按钮
            Row(){
              Button({ type: ButtonType.Circle, stateEffect: false }){
                Image($r('app.media.shezhi'))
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
            .visibility(this.showBottom?Visibility.Visible:Visibility.Hidden)
            .animation({
              duration: 300,
            })

          }
          .justifyContent(FlexAlign.SpaceBetween)  // 在两端分布
          .alignItems(VerticalAlign.Center)
          .width("100%")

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

            Column() {
              Text(this.tips)
                .width('100%')
                .height(this.windowViewSetting.fontSize)
                .fontSize(this.timeSpanFontSize)
                .fontColor(this.windowViewSetting.timeSpanFontColor)
                .textAlign(TextAlign.Center)
                .padding({
                  top:10,bottom:10
                })
              TimeTomato({horizontalFlag:this.horizontalFlag,
                windowViewSetting:this.windowViewSetting,
                fontSize:this.fontSize,
                fontColor:this.fontColor,
                backGroundColor:this.backGroundColor,
                lineColor:this.lineColor,
                viewHeight:this.viewHeight,
                viewWidth:this.viewWidth,
                isForward:this.isForward,
                timeStatus:this.timeStatus,
                tomatoTime:this.storageTime,
                restingTime:this.restingTime,
                showSecond:this.showSecond})
                .width("100%")
                .alignSelf(ItemAlign.Center)
            }
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Center)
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
            //左侧按钮，暂时没有
            Row(){}
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列
            .visibility(Visibility.Hidden)
            .animation({
              duration: 300,
            })
            .width(50)
            .height(50)
            .margin({
              left:20
            })


            //中间按钮
            Row(){
              Row(){
                if(this.timeStatus == TimeStatus.Running || this.timeStatus == TimeStatus.Resting){
                  Button('暂停')
                    .onClick(()=>this.statusChange("stop"))
                    .width(100)
                    .height(30)
                    .backgroundColor(Color.Transparent)
                    .fontColor(this.fontColor)
                    .padding(5)
                    .animation({ duration: 200 })
                    .border({ width: 2, color: this.fontColor })
                    .opacity(0.8)

                }

                if(this.timeStatus == TimeStatus.Initial || this.timeStatus == TimeStatus.Success){
                  Button('开始')
                    .onClick(()=>{this.statusChange("start")})
                    .width(100)
                    .height(30)
                    .backgroundColor(Color.Transparent)
                    .fontColor(this.fontColor)
                    .padding(5)
                    .animation({ duration: 200 })
                    .border({ width: 2, color: this.fontColor })
                    .opacity(0.8)
                }
                if(this.timeStatus == TimeStatus.Pause){
                  Row({space:20}){
                    Button('继续')
                      .onClick(()=>{this.statusChange("continue")})
                      .width(100)
                      .height(30)
                      .backgroundColor(Color.Transparent)
                      .fontColor(this.fontColor)
                      .padding(5)
                      .animation({ duration: 200 })
                      .border({ width: 2, color: this.fontColor })
                      .opacity(0.8)
                    Button('重置')
                      .onClick(()=>this.statusChange("reset"))
                      .width(100)
                      .height(30)
                      .backgroundColor(Color.Transparent)
                      .fontColor(this.fontColor)
                      .padding(5)
                      .animation({ duration: 200 })
                      .border({ width: 2, color: this.fontColor })
                      .opacity(0.8)
                  }
                }



              }
              .justifyContent(FlexAlign.Start)  // 从左开始排列
              .alignItems(VerticalAlign.Center)  // 垂直居中排列
              .visibility(this.showBottom?Visibility.Visible:Visibility.Hidden)
              .animation({
                duration: 300,
              })
            }
            .justifyContent(FlexAlign.Center)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列
            .width(200)
            .height(30)
            .borderRadius(8)



            // 右侧设置按钮
            Row(){
              Button({ type: ButtonType.Circle, stateEffect: false }){
                Image($r('app.media.huiyijilu'))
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
                this.routerPush("pages/Records")
              })
            }
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列
            .visibility(this.showBottom?Visibility.Visible:Visibility.Hidden)
            .animation({
              duration: 300,
            })
          }
          .justifyContent(FlexAlign.SpaceBetween)  // 在两端分布
          .alignItems(VerticalAlign.Center)
          .width("100%")



        }
        .height("100%")
        .alignItems(HorizontalAlign.Start)
        .justifyContent(FlexAlign.SpaceBetween)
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

let customDialogId: number = 0
let textPlaceholder:string = '为本次自律取个名字吧！';
let textValue:string = '';
let textTitle:string = '完成了一个番茄钟!'
let needRestingTitle:string = "是否小憩一会呢？"
let cancelText:string = "取消"
let confirmText:string = "休息"


@Builder
function customDialogBuilder(windowSetting:WindowViewSetting,
onConfirm: () => void,
onCancel: () => void
) {

  Column({space:10}) {
    Text(textTitle).fontSize(20).margin({ top: 10, bottom: 10 })
      .fontColor(windowSetting.fontColor)
      .margin({
        top:10
      })
    Text(needRestingTitle).fontSize(14).margin({ top: 10, bottom: 10 })
      .fontColor(windowSetting.fontColor)

    TextInput({ placeholder: textPlaceholder, text: textValue }).height(60).width('90%')
      .onChange((value: string) => {
        textValue = value
      })
      .fontColor(windowSetting.fontColor)
      .backgroundColor(windowSetting.backGroundColor)
      .margin({
        bottom:10
      })

    Flex({ justifyContent: FlexAlign.SpaceAround }) {
      Button(cancelText)
        .onClick(() => {
          promptAction.closeCustomDialog(customDialogId)
          onCancel()
        }).width(100)
        .height(30)
        .backgroundColor(Color.Transparent)
        .fontColor(windowSetting.fontColor)
        .padding(5)
        .animation({ duration: 200 })
        .border({ width: 2, color: windowSetting.fontColor })
        .opacity(0.8)

      Button(confirmText)
        .onClick(() => {
          promptAction.closeCustomDialog(customDialogId)

          onConfirm()
        }).width(100)
        .height(30)
        .backgroundColor(windowSetting.fontColor)
        .fontColor(windowSetting.mainBackGroundColor)
        .padding(5)
        .animation({ duration: 200 })
        .border({ width: 2, color: windowSetting.fontColor })
        .opacity(0.8)
    }.margin({ bottom: 10 })
  }.borderRadius(10)
}
