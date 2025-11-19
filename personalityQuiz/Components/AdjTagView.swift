import SwiftUI

struct AdjTagView: View {
  let text: String

  var body: some View {
    Text(text)
      .font(
        Font.custom("FakePearl", size: 18)
          .weight(.medium)
      )
      .padding(.horizontal, 24)
      .padding(.vertical, 10)
      .frame(minHeight: 48)
      .background(.cookie900)
      .foregroundColor(.white)
      .cornerRadius(999)
      .overlay(
        RoundedRectangle(cornerRadius: 999)
          .inset(by: 0.35)
          .stroke(.cookie200, lineWidth: 0.7)
      )
  }
}

#Preview {
  AdjTagView(text: "標籤")
}
