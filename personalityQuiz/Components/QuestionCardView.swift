import SwiftUI

// 題目框
struct QuestionCardView: View {
  @Binding var currentIndex: Int
  let questions: [Question]

  var body: some View {
    // 題目框
    VStack(alignment: .leading, spacing: 96) {
      // 題號
      HStack(alignment: .bottom, spacing: 4) {
        Text("\(currentIndex + 1)")
          .font(
            Font.custom("FakePearl", size: 36)
              .weight(.medium)
          )
          .foregroundColor(.mint400)
        Text("/ 10")
          .font(
            Font.custom("FakePearl", size: 20)
              .weight(.medium)
          )
          .foregroundColor(.mint400)
      }
      .padding(.leading, 20)
      .padding(.trailing, 0)
      .padding(.vertical, 0)

      // 題目文字
      Text(questions[currentIndex].text)
        .font(
          Font.custom("FakePearl", size: 24)
            .weight(.medium)
        )
        .lineSpacing(24 * 0.4)
        .foregroundColor(.cookie900)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .padding(.horizontal, 36)
    }
    .padding(.horizontal, 0)
    .padding(.vertical, 32)
    .frame(width: 354, height: 378, alignment: .topLeading)
    .background(.white)
    .cornerRadius(24)
    .overlay(
      RoundedRectangle(cornerRadius: 24)
        .inset(by: 0.5)
        .stroke(.cookie900.opacity(0.2), lineWidth: 1)
    )
  }
}
