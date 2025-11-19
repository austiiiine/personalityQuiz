import SwiftUI

// primary button
struct PrimaryButtonStyle: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .padding(10)
      .frame(width: 354, alignment: .center)
      .frame(minHeight: 48)
      .background(.mint400)
      .cornerRadius(999)
      .overlay(
        RoundedRectangle(cornerRadius: 999)
          .inset(by: 0.35)
          .stroke(.black.opacity(0.2), lineWidth: 0.7)
      )
      .opacity(configuration.isPressed ? 0.5 : 1)
  }
}

// secondary button
struct SecondaryButtonStyle: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .padding(10)
      .frame(width: 354, alignment: .center)
      .frame(minHeight: 48)
      .background(.cookie200)
      .cornerRadius(999)
      .overlay(
        RoundedRectangle(cornerRadius: 999)
          .inset(by: 0.35)
          .stroke(.black.opacity(0.2), lineWidth: 0.7)
      )
      .opacity(configuration.isPressed ? 0.5 : 1)
  }
}

// 選項按鈕
struct OptionButtonStyle: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .padding(.leading, 24)
      .padding(.trailing, 10)
      .padding(.vertical, 10)
      .frame(maxWidth: 354, alignment: .leading)
      .frame(minHeight: 48)
      .background(.cookie200)
      .cornerRadius(999)
      .overlay(
        RoundedRectangle(cornerRadius: 999)
          .inset(by: 0.35)
          .stroke(.black.opacity(0.2), lineWidth: 0.7)
      )
      .opacity(configuration.isPressed ? 0.5 : 1) // 點擊效果
  }
}

//#Preview {
//  Button {
//
//  } label: {
//    Text("選項")
//      .font(
//        Font.custom("FakePearl", size: 20)
//          .weight(.regular)
//      )
//      .lineSpacing(24 * 0.4)
//      .foregroundColor(.cookie900)
//      .frame(maxWidth: .infinity, alignment: .topLeading)
//  }
//    .buttonStyle(OptionButtonStyle())
//}
