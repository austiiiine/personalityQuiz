import SwiftUI

struct ResultView: View {
  let result: AnimalResult
  let onRestart: () -> Void
  let onEnd: () -> Void

  var body: some View {
    ScrollView {
      VStack(spacing: 20) {

        // 動物名稱
        Text(result.type.rawValue)
          .font(
            Font.custom("FakePearl", size: 34)
              .weight(.semibold)
          )
          .foregroundStyle(.cookie900)

        ZStack {
          // 圖片
          Image(result.type.imageName)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: 285)
            .shadow(color: .black.opacity(0.25), radius: 2.5, x: 0, y: 0)
            .padding(.bottom, 8)

          // 形容詞標籤
          AdjTagView(text: result.adjectives[0])
            .offset(x: -100, y: -140)
          AdjTagView(text: result.adjectives[1])
            .offset(x: 130, y: 0)
          AdjTagView(text: result.adjectives[2])
            .offset(x: -120, y: 40)

          // 畫面裝飾
          Image("star1")
            .offset(x: 110, y: -100)
          Image("star2")
            .offset(x: -115, y: -10)
            .zIndex(-1)

          // slogan
          ZStack {
            Rectangle()
              .foregroundColor(.clear)
              .frame(width: 354, height: 48)
              .background(.white)
              .cornerRadius(999)
              .overlay(
                RoundedRectangle(cornerRadius: 999)
                  .inset(by: 0.5)
                  .stroke(Color(red: 0.4, green: 0.22, blue: 0.16).opacity(0.2), lineWidth: 1)
              )
              .rotationEffect(Angle(degrees: -1.75))
            HStack {
              Text(result.slogan)
                .font(
                  Font.custom("FakePearl", size: 20)
                )
                .foregroundStyle(.cookie900)
            }
            .padding(.vertical, 10)
            .frame(width: 354, height: 48)
            .background(.white)
            .cornerRadius(999)
            .overlay(
              RoundedRectangle(cornerRadius: 999)
                .inset(by: 0.35)
                .stroke(.black.opacity(0.2), lineWidth: 0.7)
            )
            .rotationEffect(Angle(degrees: -0.25))
          }
          .offset(y: 150)
          .zIndex(3)
        }
        .frame(minHeight: 360)


        // 分析內容
        VStack(spacing: 16) {
          Text("性格分析")
            .font(
              Font.custom("FakePearl", size: 24)
                .weight(.semibold)
            )
            .multilineTextAlignment(.leading)
            .foregroundColor(.cookie900)
            .frame(maxWidth: 354, alignment: .leading)
          Text(result.analysis)
            .font(Font.custom("FakePearl", size: 18))
            .lineSpacing(18 * 0.4)
            .multilineTextAlignment(.leading)
            .foregroundColor(.cookie900)
            .frame(maxWidth: 354, alignment: .leading)
        }
        .padding(.top, 12)
        .frame(maxWidth: .infinity, alignment: .center)

        //Spacer()
        HStack(spacing: 12) {
          ForEach(0..<3) { _ in
            Circle()
              .frame(width: 5)
              .foregroundStyle(.cookie900)
          }
        }
        .padding(.top, 12)

        // 按鈕們
        VStack(spacing: 12) {
          Button(action: onRestart) {
            Text("再玩一次")
              .font(
                Font.custom("FakePearl", size: 20)
                .weight(.medium)
              )
              .foregroundStyle(.mint100)
          }
          .buttonStyle(PrimaryButtonStyle())

          Button(action: onEnd) {
            Text("結束測驗")
              .font(
                Font.custom("FakePearl", size: 20)
                  .weight(.medium)
              )
              .foregroundStyle(.cookie900)
          }
          .buttonStyle(SecondaryButtonStyle())
        }
        .padding(.top, 20)
      }
      .padding(.top, 24)
    }
  }
}


#Preview {
  ResultView(result: AnimalResult(
    type: .cat,
    adjectives: ["慵懶", "敏感", "獨立"],
    slogan: "能量要省著用，舒適才是最高原則",
    analysis: "你需要自己的步調和空間。你對環境敏感，但不會吵鬧；你外表安靜，內心卻充滿想法。你不是高冷，你只是尊重自己的能量。"
    ),
             onRestart: {},
             onEnd: {}
  )

}
