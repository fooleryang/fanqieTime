
import { WindowViewSetting } from "../model/WindowViewSetting"

@Component
struct OneTimeCard{
  @Prop num:number
  @Prop y_position:string
  @Prop x_position:string
  @Prop rotate_angle:number
  @Prop type:string
  @Prop animate:boolean = false

  @Prop windowViewSetting:WindowViewSetting;
  @Prop fontSize:number;
  @Prop fontColor:string;
  @Prop backGroundColor:string;
  @Prop lineColor:string;
  @Prop viewHeight:number;
  @Prop viewWidth:number;

  build(){


    Column(){
      Text(`${this.num}`)
        .fontSize(this.fontSize)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.fontColor)
        .backgroundColor(this.backGroundColor)
        .width(this.viewWidth)
        .height(this.fontSize)
        .textAlign(TextAlign.Center)
        .margin({
          top :this.type === 'bottom' ? -this.fontSize/2 :0,
        })
        .clip(true)

    }
    .width(this.viewWidth)
    .height(this.fontSize/2)
    .rotate({
      x: 1,
      y: 0,
      z: 0,
      angle: this.animate?-this.rotate_angle:0,//false不需要动画
      centerY: this.y_position,
      centerX: this.x_position,
      perspective: this.type === 'bottom' ? -10 :-20
    })
    // .shadow({
    //   offsetX: this.rotate_angle==0?10:0,
    //   offsetY: this.rotate_angle==0?10:0,
    //   radius: this.rotate_angle==0?10:0,
    //   color: this.fontColor
    // })

    .clip(true)

  }
}

@Component
export struct TimeCard {
  @Prop windowViewSetting:WindowViewSetting;
  @Prop fontSize:number;
  @Prop fontColor:string;
  @Prop backGroundColor:string;
  @Prop lineColor:string;
  @Prop viewHeight:number;
  @Prop viewWidth:number;

  @State rotate_angle1:number = 0
  @State rotate_angle2:number = 0
  @State rotate_angle3:number = -90
  @State rotate_angle4:number = 0
  @State num_before: number = 0;
  @Prop @Watch('onAnimateChange') numPro: number = 1;
  @State num:number = 1;
  @State num_next: number = 2;
  // top
  @State y_center1:string = '100%'
  @State x_center1:string = '100%'
  // bottom
  @State y_center2:string = '0%'
  @State x_center2:string = '50%'



  aboutToAppear() {
    //最开始，初始化变量
    this.num = this.numPro
    this.num_before = this.num==0?this.num-1:9
    this.num_next = (this.num + 1)%10
  }

  onAnimateChange(){
    this.num_next = this.numPro

    this.book_animate()

  }

  private book_animate(){
    // 通过animateTo方法为组件添加动效，动效时长要小于setInterval函数调用周期
    animateTo({ duration:300,onFinish:()=>{
      // 动画结束时，A显示的数字跟B显示的数字相等
      this.num_before = this.num

      animateTo({duration:100,onFinish:()=>{
        // this.num = (this.num + 1) % 10
        this.num = this.numPro
        this.rotate_angle1 = 0
        this.rotate_angle3 = -90

      }},()=>{
        this.rotate_angle3 = 0 // 90=> 0 显示出来
        // this.num_next =  (this.num + 1) % 10
      })

    }
    },()=>{
      // 动画开始，上前转90
      // this.num_next = (this.num + 1) % 10
      this.rotate_angle1 = 90

    })

  }


  build() {
    Column(){

      Stack(){
        // A组件的引用配置
        OneTimeCard({num:this.num_next,rotate_angle:this.rotate_angle2,
          fontSize:this.fontSize,
          fontColor:this.fontColor,
          backGroundColor:this.backGroundColor,
          lineColor:this.lineColor,
          viewHeight:this.viewHeight,
          viewWidth:this.viewWidth
        })

        // B组件的引用配置
        OneTimeCard({num:this.num,rotate_angle:this.rotate_angle1,
          y_position:this.y_center1,x_position:this.x_center1
        ,animate:true,
          fontSize:this.fontSize,
          fontColor:this.fontColor,
          backGroundColor:this.backGroundColor,
          lineColor:this.lineColor,
          viewHeight:this.viewHeight,
          viewWidth:this.viewWidth})



      }
      Text()
        .fontSize(0)
        .width(this.viewWidth)
        .height(3)
        .backgroundColor(this.lineColor)
        .alignSelf(ItemAlign.Center)


      Stack(){

        // C组件的引用配置
        OneTimeCard({num:this.num,rotate_angle:this.rotate_angle4
        ,type:"bottom",
          fontSize:this.fontSize,
          fontColor:this.fontColor,
          backGroundColor:this.backGroundColor,
          lineColor:this.lineColor,
          viewHeight:this.viewHeight,
          viewWidth:this.viewWidth})
        // D组件的引用配置
        OneTimeCard({num:this.num_next,rotate_angle:this.rotate_angle3,
          y_position:this.y_center2,x_position:this.x_center2,
          animate:true,type:"bottom",
          fontSize:this.fontSize,
          fontColor:this.fontColor,
          backGroundColor:this.backGroundColor,
          lineColor:this.lineColor,
          viewHeight:this.viewHeight,
          viewWidth:this.viewWidth})
      }
    }

  }
}