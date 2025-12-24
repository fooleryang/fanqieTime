export class TimeUtil {

  //获取时间格式   小时:分钟:秒
  public static formatTime(date: Date): string {
    const hours = date.getHours().toString().padStart(2, '0');
    const minutes = date.getMinutes().toString().padStart(2, '0');
    const seconds = date.getSeconds().toString().padStart(2, '0');
    return `${hours}:${minutes}:${seconds}`;
  }

  // 返回时间单字数组
  public static getTimeArray(date: Date) :number[]{
    const hours = date.getHours().toString().padStart(2, '0');
    const minutes = date.getMinutes().toString().padStart(2, '0');
    const seconds = date.getSeconds().toString().padStart(2, '0');
    const timeString = hours + minutes + seconds;
    const timeChars = timeString.split('');

    const numberArray:number[] = []
    timeChars.forEach(item=>{
      numberArray.push(Number(item))
    })

    return numberArray;
  }
  public static getTimeArrayBySecond(allSecond:number):number[]{
    const hours = Math.floor(allSecond / 3600).toString().padStart(2, '0');
    const remaining_minutes = Math.floor((allSecond % 3600) / 60).toString().padStart(2, '0');
    const second = (allSecond % 60).toString().padStart(2, '0');

    // 拼接成字符串并转换为字符数组
    const charArray = (hours + remaining_minutes + second).split('');

    // 将字符数组转换为数字数组
    const numberArray: number[] = [];
    charArray.forEach(item => {
      numberArray.push(Number(item));
    });
    return numberArray
  }

  public static getWeekNameByNumber(week:number):string{
    const weekDays = ["星期天", "星期一", "星期二", "星期三", "星期四", "星期五", "星期六"];
    return weekDays[week]
  }

  public static getTimeAndWeek(date: Date):TimeAndWeek{
    const year = date.getFullYear()
    const month = date.getMonth() + 1;
    const day = date.getDate()
    const week = date.getDay() //0 表示星期天，1 表示星期一，依此类推

    return {
      year,month,day,week
    }
  }

  public static setFontSizeByWindowsSize(width:number,height:number):number{

    let designWidth = 375; // 设计宽度
    let scaleFactor = width / designWidth;
    return 20 * scaleFactor

  }
}

export interface TimeAndWeek {
  year: number;
  month: number;
  day: number;
  week: number; // 如果你想返回中文星期名称，使用 string 类型
}