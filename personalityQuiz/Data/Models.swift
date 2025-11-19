import SwiftUI

// 題目
struct Question: Identifiable {
  let id = UUID()
  let text: String
  let options: [Option]
}

// 選項
struct Option: Identifiable {
  let id = UUID()
  let text: String
  let animal: AnimalType // 該選項會加分的動物
}

// 測驗結果類型
enum AnimalType: String, CaseIterable {
  case fox = "靈巧小狐狸"
  case cat = "省電小貓咪"
  case puppy = "快樂小狗勾"
  case panda = "佛系小熊貓"
  case rabbit = "溫柔小兔嘰"
  case penguin = "穩重小企鵝"

  // 給圖片用的名字
  var imageName: String {
    return String(describing: self)
  }
}

// 測驗結果 metadata
struct AnimalResult {
  let type: AnimalType // 動物類型
  let adjectives: [String] // 三個形容詞
  let slogan: String // 一句話代表
  let analysis: String // 分析內容
}
