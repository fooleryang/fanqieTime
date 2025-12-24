import { relationalStore } from '@kit.ArkData';

interface defaultConfig {
  name: string;
  securityLevel: relationalStore.SecurityLevel;
  encrypt: boolean;
  customDir: string;
  isReadOnly: boolean;
}

let context = getContext(this)
const dataDefaultConfig: defaultConfig = {
  name: 'RdbTest.db',
  securityLevel: relationalStore.SecurityLevel.S3,
  encrypt: false,
  customDir: 'customDir/subCustomDir',
  isReadOnly: false,
};

const appVersion = 1

const tableCreateSql: Map<number,string> = new Map([
  [1,
    "CREATE TABLE IF NOT EXISTS records (\n" +
    "    id INTEGER PRIMARY KEY AUTOINCREMENT,\n" +
    "    title TEXT NOT NULL,                 \n" +
    "    type INTEGER NOT NULL,                 \n" +
    "    createTime DATETIME DEFAULT CURRENT_TIMESTAMP, \n" +
    "    startTime DATETIME,                  \n" +
    "    duration INTEGER                    \n" +
    ");"],
  [2,""]
])

export let DataStore : relationalStore.RdbStore = {  } as relationalStore.RdbStore;


interface resultI {
  key:string,
  value:string
}

export class DatabaseManager{

  static initFlag = false;
  static  initializeDatabase(context:Context)  {
    console.log("init database")
    relationalStore.getRdbStore(context, dataDefaultConfig, (err, store) => {
      if (err) {
        console.error(`inserting data Failed to get RdbStore. Code:${err.code}, message:${err.message}`);

      } else {
        console.info('inserting data Succeeded in getting RdbStore.');
        DataStore = store;
        DatabaseManager.initFlag = true
        // 当数据库创建时，数据库默认版本为0
        if (store.version === 0) {
          store.executeSql(tableCreateSql.get(appVersion)); // 创建数据表
          // 设置数据库的版本，入参为大于0的整数
          store.version = appVersion;
        }
        //todo 版本不一致时，是否需要修改数据库表

      }
    });

  }


  // 向数据库中插入数据
  static async insertDatas(tableName: string, valueBucket:relationalStore.ValuesBucket) {
    console.info(`inserting data`);
    if (!DatabaseManager.initFlag) {
      console.error('Database not initialized.');
      return;
    }

    DataStore.insert(tableName, valueBucket, (err, rowId: number) => {
      if (err) {
        console.error(`inserting data failed. Code: ${err.code}, message: ${err.message}`);
        return;
      }
      console.info(`inserting data succeeded. Row ID: ${rowId}`);
    });

  }

  //更新
  static async updateDatas(tableName: string, valueBucket:relationalStore.ValuesBucket, key:string, val:relationalStore.ValueType) {
    let predicates = new relationalStore.RdbPredicates(tableName); // 创建表tableName的predicates
    predicates.equalTo(key, val); // 匹配表tableName中key为val的字段
    if (!DatabaseManager.initFlag) {
      console.error('Database not initialized.');
      return;
    }
    DataStore.update(valueBucket, predicates, (err, rowId: number) => {
      if (err) {
        console.error(`Failed to insert data. Code:${err.code}, message:${err.message}`);
        return;
      }
      console.info(`Succeeded in inserting data. rowId:${rowId}`);
    })


  }


  //根据谓词指定的查询条件查找数据
  static async getDatas(tableName: string, atomArr: Array<string>, key: string = '', val: string | number = '')
  :Promise<relationalStore.ResultSet> {
    let predicates = new relationalStore.RdbPredicates(tableName);
    if(key !== '')
      predicates.equalTo(key, val);


    return new Promise((resolve, reject) => {
      if (!DatabaseManager.initFlag) {
        console.error('Database not initialized.');
        return;
      }
      DataStore.query(predicates, atomArr, (err, resultSet) => {
        if (err) {
          console.error(`Failed to query data. Code:${err.code}, message:${err.message}`);
          reject(err);
          return;
        }
        resolve(resultSet);
        console.info(`ResultSet column names: ${resultSet.columnNames}, column count: ${resultSet.columnCount}`);
      })

    })
  }


  public static  resultSetToMap(resultSet:relationalStore.ResultSet){
    const result: Array<Array<resultI>> = [];
    while (resultSet.goToNextRow()) {
      const row: Array<resultI> = [];
      for (let index = 0; index < resultSet.columnNames.length; index++) {
        const key = resultSet.columnNames[index];
        const value = resultSet.getString(resultSet.getColumnIndex(key));
        row.push({ key, value });
      }
      result.push(row);
    }
    return result;
  }
}
