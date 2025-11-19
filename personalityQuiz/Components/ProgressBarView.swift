import SwiftUI

struct ProgressBarView: View {
  let current: Int         // 當前題號
  let total: Int           // 題目總數
  let trackColor: Color    // 底色
  let progressColor: Color // 填色
  let height: CGFloat      // 高度

  private var progressRatio: CGFloat {
    total == 0 ? 0 : CGFloat(current) / CGFloat(total)
  }

  var body: some View {
    GeometryReader { geo in
      ZStack(alignment: .leading) {

        // 底色
        RoundedRectangle(cornerRadius: height / 2)
          .fill(trackColor)
          .frame(height: height)

        // 進度條
        RoundedRectangle(cornerRadius: height / 2)
          .fill(progressColor)
          .frame(width: geo.size.width * progressRatio,
                 height: height)
      }
    }
    .frame(width: 354 ,height: height)
    .animation(.easeOut(duration: 0.25), value: current)
  }
}

#Preview {
  ProgressBarView(current: 1, total: 10, trackColor: .cookie200, progressColor: .mint400, height: 10)
}
