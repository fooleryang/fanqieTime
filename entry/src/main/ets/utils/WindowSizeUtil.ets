export interface winFontSize{
  fontSize:number;
  otherFontSize:number;
}

export class WindowSizeUtil{


  // 屏幕宽度，是否横屏来设置字体大小
  public static  setFontSizeByWindowsSize(width:number,horizontal:boolean,showSecond:boolean = false): winFontSize{

    let fontSize = 0;
    let otherFontSize = 0;

    let ratioH = 0.55 + (showSecond?0:0.2)
    let ratioV = 0.3  + (showSecond?0:0.2)

    //横屏
    if(horizontal){
      fontSize = width /6 * ratioH;
      otherFontSize =  fontSize *0.2 > 40?40:fontSize *0.2
    }
    else{
      //竖屏
      fontSize = width /6 * ratioV;
      otherFontSize = fontSize *0.2 > 40? 40:fontSize *0.2
    }


    return {
      fontSize,
      otherFontSize
    } as winFontSize
  }


}