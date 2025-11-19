import SwiftUI

struct ResultView: View {
  let result: AnimalResult
  let onRestart: () -> Void
  let onEnd: () -> Void

  var body: some View {
    ScrollView {
      VStack(spacing: 16) {

        // 圖片
        Image(result.type.imageName)
          .resizable()
          .scaledToFit()
          .frame(maxWidth: 240)
          .padding(.bottom, 8)

        // 動物名稱
        Text(result.type.rawValue)
          .font(.largeTitle.bold())

        // 形容詞 tag
        HStack {
          ForEach(result.adjectives, id: \.self) { word in
            Text(word)
              .font(.caption)
              .padding(.horizontal, 10)
              .padding(.vertical, 6)
              .background(Color(.systemGray6))
              .cornerRadius(999)
          }
        }

        // slogan
        Text(result.slogan)
          .font(.headline)
          .padding(.top, 8)

        // 分析內容
        Text(result.analysis)
          .font(.body)
          .multilineTextAlignment(.leading)
          .padding(.top, 4)

        Spacer()

        // 按鈕們
        VStack(spacing: 12) {
          Button(action: onRestart) {
            Text("再玩一次")
              .font(.headline)
              .padding()
              .frame(maxWidth: .infinity)
              .background(Color.green.opacity(0.8))
              .foregroundColor(.white)
              .cornerRadius(12)
          }

          Button(action: onEnd) {
            Text("結束遊戲")
              .font(.headline)
              .padding()
              .frame(maxWidth: .infinity)
              .background(Color.red.opacity(0.8))
              .foregroundColor(.white)
              .cornerRadius(12)
          }
        }
        .padding(.top, 20)
      }
      .padding()
    }
  }
}


//#Preview {
//  ResultView(result: AnimalResult(
//    type: .puppy,
//    adjectives: ["親切", "溫暖", "外向"],
//    slogan: "一出現世界的亮度就自動＋20！",
//    analysis: "你的溫暖是天生的。你真心對人好，也喜歡讓大家開心。你是團體中的亮點、朋友中的能量源，只要你在，世界就不會太糟。"
//  ))
//}
