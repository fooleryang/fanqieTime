import { WindowViewSetting } from '../model/WindowViewSetting';
import { router } from '@kit.ArkUI';
import { RecordView } from '../view/RecordView';
import { DatabaseManager } from '../databaseSetting/DatabaseManager';
import { relationalStore, ValuesBucket, ValueType } from '@kit.ArkData';

@Entry
@Component
struct Records {


  @StorageLink('winWidth') winWidth: number = 1260;
  @StorageLink('winHeight') winHeight: number = 2224;
  @StorageLink('windowViewSetting') windowViewSetting:WindowViewSetting = new WindowViewSetting();

  @State selectedIndex: number = 0;
  @State showBottom:boolean = false;

  @State recordList:Array<Map<string, Object | undefined | null>> = []

  @State slipButton:boolean = false


  pageInfos: NavPathStack = new NavPathStack();



  aboutToAppear() {
    this.checkWindowView()
    this.getRecordsList()
  }


  //检测屏幕宽高，设置字体大小
  checkWindowView = ()=>{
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
  @Builder itemEnd(index: number) {
    // 构建尾端滑出组件
    Row(){
      Button({ type: ButtonType.Circle }) {
        Row(){
          Image($r('app.media.zhuti'))
            .width(100)
            .height(100)
            .backgroundColor(this.windowViewSetting.backGroundColor)
        }
      }
      .onClick(() => {
      })
      Button({ type: ButtonType.Circle }) {
        Row(){
          Image($r('app.media.zhuti'))
            .width(100)
            .height(100)
            .backgroundColor(this.windowViewSetting.backGroundColor)
        }
      }
      .onClick(() => {
      })
    }
    .borderRadius({
      topRight:8,bottomRight:8
    })

  }


  // 按钮点击时切换正计时和倒计时
  private onButtonClick(index: number) {
    this.selectedIndex = index;
    this.getRecordsList()
  }

  getRecordsList = () =>{
    if(this.selectedIndex == 0){
      //番茄时间
      DatabaseManager.getDatas('records',['id','title','duration','type','createTime','startTime'],'type',0)
        .then(resultSet =>{
          console.log("queryResult",resultSet.columnCount)
          let records: Array<Map<string, Object | undefined | null>> = [];
          while (resultSet.goToNextRow()) {
            let valuesBucket: Map<string,Object|undefined|null> = new Map();
            // 将每个字段值放入 ValuesBucket 中
            valuesBucket.set('id',resultSet.getString(resultSet.getColumnIndex('id')));
            valuesBucket.set('title', resultSet.getString(resultSet.getColumnIndex('title')));
            valuesBucket.set('duration', resultSet.getString(resultSet.getColumnIndex('duration')));
            valuesBucket.set('type', resultSet.getString(resultSet.getColumnIndex('type')));
            valuesBucket.set('createTime', resultSet.getString(resultSet.getColumnIndex('createTime')));
            valuesBucket.set('startTime', resultSet.getString(resultSet.getColumnIndex('startTime')));

            records.push(valuesBucket); // 将封装好的 ValuesBucket 添加到结果数组
          }
          // 释放数据集的内存
          resultSet.close();

          this.recordList = records

        })
    }
    else{
      // 正计时
      DatabaseManager.getDatas('records',['id','title','duration','type','createTime','startTime'],'type',1)
        .then(resultSet =>{
          console.log("queryResult",resultSet.columnCount)
          let records: Array<Map<string, Object | undefined | null>> = [];
          while (resultSet.goToNextRow()) {
            let valuesBucket: Map<string,Object|undefined|null> = new Map();
            // 将每个字段值放入 ValuesBucket 中
            valuesBucket.set('id',resultSet.getString(resultSet.getColumnIndex('id')));
            valuesBucket.set('title', resultSet.getString(resultSet.getColumnIndex('title')));
            valuesBucket.set('duration', resultSet.getString(resultSet.getColumnIndex('duration')));
            valuesBucket.set('type', resultSet.getString(resultSet.getColumnIndex('type')));
            valuesBucket.set('createTime', resultSet.getString(resultSet.getColumnIndex('createTime')));
            valuesBucket.set('startTime', resultSet.getString(resultSet.getColumnIndex('startTime')));

            records.push(valuesBucket); // 将封装好的 ValuesBucket 添加到结果数组
          }
          // 释放数据集的内存
          resultSet.close();

          this.recordList = records

        })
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
                router.back();
              })
            }
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列
            Row(){
              Text("历史记录")
                .fontSize(this.windowViewSetting.timeSpanFontSize)
                .fontColor(this.windowViewSetting.fontColor)
            }
            .justifyContent(FlexAlign.Center)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列
            .width(200)
            .height(30)
            .borderRadius(8)

            // 右侧占位置的按钮
            Row(){
            }
            .width(50)
            .height(50)
            .margin({
              right:20
            })
            .justifyContent(FlexAlign.Start)  // 从左开始排列
            .alignItems(VerticalAlign.Center)  // 垂直居中排列
          }
          .justifyContent(FlexAlign.SpaceBetween)  // 在两端分布
          .alignItems(VerticalAlign.Center)
          .width("100%")
          .padding(0).margin(0)
          Row(){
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
                    .fontColor(this.windowViewSetting.fontColor)
                    .padding(5)
                    .opacity(this.selectedIndex === 0?1:0.8)
                    .animation({ duration: 200 })

                  Button('正计时')
                    .onClick(() => this.onButtonClick(1))
                    .width('50%')
                    .height(50)
                    .backgroundColor(Color.Transparent)
                    .fontColor(this.windowViewSetting.fontColor)
                    .padding(5)
                    .opacity(this.selectedIndex === 1?1:0.8)
                    .animation({ duration: 200 })

                }
              }
              .width('100%')
              .height(30)
              .backgroundColor(this.windowViewSetting.backGroundColor)
              .borderRadius(8)
              .opacity(0.8)
            }
            .justifyContent(FlexAlign.Center)
            .alignItems(VerticalAlign.Center)
            .width(200)
            .height(30)
            .borderRadius(8)
          }
          .width("100%")
          .justifyContent(FlexAlign.Center)
          .alignItems(VerticalAlign.Center)

        }
        .height("100%")
        .alignItems(HorizontalAlign.Start)
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .height("15%")

      // main
      GridCol({ span: { sm: 12 } }) {
        GridRow() {
          GridCol({ span: { sm: 12 } }) {
            Row(){
              if(this.recordList.length == 0){
                Row(){
                  Image($r('app.media.kong'))
                    .width(200)
                    .height(150)
                    .fillColor(this.windowViewSetting.backGroundColor)
                    .opacity(0.3)
                }
                .height("100%")
                .width("100%")
                .alignItems(VerticalAlign.Center)
                .justifyContent(FlexAlign.Center)


              }
              List({space:20}){

                ForEach(this.recordList, (item:Record,index) => {
                  ListItem() {
                      RecordView({
                        title:item.title,
                        startTime:item.startTime,
                        duration:item.duration,
                        slipButton:this.slipButton
                      })
                  }
                  .swipeAction({
                    end: {
                      builder: () => { this.itemEnd(index) },
                    },
                    onOffsetChange: (offset)=>{
                      console.log("off",offset)
                      if(offset < 0){
                        this.slipButton = true
                      }
                      else{
                        this.slipButton = false
                      }
                    }
                  })
                  .borderRadius(8)
                  .clip(true)
                })
              }
              .padding({
                top:20,right:20,left:20,bottom:30
              })
              .height("100%")
              .scrollBar(BarState.Auto)
            }
            .alignItems(VerticalAlign.Center)
            .justifyContent(FlexAlign.Center)

          }

        }
      }
      .height("85%").width("100%")
      .margin(0).padding(0)


    }
    .width('100%').height('100%')
    .margin(0).padding(0)
    .backgroundColor(this.windowViewSetting.mainBackGroundColor)
    .onClick(()=>{
      this.showBottom = !this.showBottom
    })

  }
}

class Record{

  id:number;
  title: string;
  duration: number;
  type: number;
  createTime: string;
  startTime: string;

  constructor(startTime:string = '2024-12-18 14:46:40',title:string='番茄钟',duration:number=45,
    type:number = 0,id:number=0,createTime:string='') {
    this.startTime = startTime;
    this.title = title;
    this.duration =duration;
    this.type = type;
    this.id = id;
    this.createTime = createTime;
  }
}