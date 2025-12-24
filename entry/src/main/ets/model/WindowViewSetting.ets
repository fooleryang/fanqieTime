
// FlipViewModel 用来保存每个时间字符的文本
export  class WindowViewSetting {
  // Observed properties in ArkUI can be managed using State

  public fontSize: number = 80;
  public fontColor:string = "#FFFFFF"
  public backGroundColor: string = "#ff949292"

  public lineColor: string = "#FFB5B1B1"
  public perspective:number = 30
  public viewHeight:number = this.fontSize * 1.25
  public viewWidth: number = this.fontSize * 0.65
  public borderRadius:number = 8

  public timeSpanFontSize:number = 80;
  public timeSpanFontColor:string = "#FFFFFF";
  public mainBackGroundColor:string = "#000000";
  public showSecond:boolean = true; //展示秒

  public getViewWidth(fontSize:number):number{
    return fontSize * 0.65
  }
  public getViewHeight(fontSize:number):number{
    return fontSize * 1.25
  }


  constructor(timeSpanFontSize: number = 24
    ,timeSpanFontColor: string = "#FFFFFF",
    fontSize: number = 80,
    perspective:number = 30
    ,borderRadius:number = 8,
    fontColor:string = "#FFFFFF",
    backGroundColor:string="#ff919090",
    lineColor:string="#FFB5B1B1",
    mainBackGroundColor:string =  "#000000",
    showSecond:boolean = true){

    this.fontSize = fontSize;
    this.perspective = perspective;
    this.viewHeight = this.fontSize * 1.25
    this.viewWidth = this.fontSize * 0.55
    this.fontColor = fontColor;
    this.lineColor = lineColor;
    this.backGroundColor = backGroundColor;
    this.borderRadius = borderRadius
    this.timeSpanFontSize = timeSpanFontSize;
    this.timeSpanFontColor = timeSpanFontColor;
    this.mainBackGroundColor = mainBackGroundColor;
    this.showSecond = showSecond;
  }

}
