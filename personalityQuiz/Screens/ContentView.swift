import SwiftUI

struct ContentView: View {

  // 管理頁面狀態
  enum GameState {
    case start     // 開始畫面
    case quiz      // 做題目
    case result    // 看結果
  }

  @State private var gameState: GameState = .start // 記錄目前遊戲狀態
  @State private var questions: [Question] = quizQuestions.shuffled() // 打亂題庫
  @State private var currentIndex: Int = 0 // 目前題號
  @State private var finalResult: AnimalResult? = nil // 最後結果，為 optional

  // 記錄每個動物積分的 dictionary，型別為 [AnimalType: Int]
  @State private var scores: [AnimalType: Int] =
  Dictionary(
    uniqueKeysWithValues: AnimalType.allCases.map { ($0, 0) }
  )

  // 退出確認
  @State private var showAlert = false

  // 主程式
  var body: some View {
    ZStack {
      Color.cookie100
        .ignoresSafeArea()

      switch gameState {
      case .start:
        startView
      case .quiz:
        quizView
      case .result:
        if let result = finalResult {
          ResultView(result: result,
                     onRestart: restartQuiz,
                     onEnd: { gameState = .start })
        }
      }
    }
  }

  // View：遊戲起始畫面
  private var startView: some View {
    VStack(spacing: 20) {
      Text("動物性格小測驗")
        .font(.largeTitle.bold())

      Text("看看你是哪種小動物！")
        .font(.title3)
        .foregroundColor(.secondary)

      // 開始測驗按鈕
      Button {
        restartQuiz()        // 重置所有資料
        gameState = .quiz    // 進入題目
      } label: {
        Text("開始測驗")
          .font(.title2.bold())
          .padding()
          .frame(maxWidth: .infinity)
          .background(Color.blue.opacity(0.8))
          .foregroundColor(.white)
          .cornerRadius(12)
      }
      .padding(.horizontal)
    }
  }

  // View：題目畫面
  private var quizView: some View {
    VStack(spacing: 32) {

      // 進度條區塊
      ProgressBarView(current: currentIndex + 1, total: 10, trackColor: .cookie200, progressColor: .mint400, height: 10)

      // 題目框
      ZStack {
        Rectangle()
          .foregroundColor(.clear)
          .frame(width: 354, height: 378)
          .background(.white)
          .cornerRadius(24)
          .overlay(
            RoundedRectangle(cornerRadius: 24)
              .inset(by: 0.5)
              .stroke(Color(red: 0.4, green: 0.22, blue: 0.16).opacity(0.2), lineWidth: 1)
          )
          .rotationEffect(Angle(degrees: -3))

        QuestionCardView(
          currentIndex: $currentIndex,
          questions: questions
        )
      }

      // 選項 & 退出測驗按鈕
      VStack(spacing: 16) {
        // 把每一題跑一遍的 loop
        // ForEach(陣列) -> 讓陣列裡的每個元素產生一個 View
        ForEach(questions[currentIndex].options) { option in
          // 每個 option 變成一個 Button
          Button {
            // 按下按鈕後呼叫 optionHandler() 處理計算 + 切換下一題
            optionHandler(option)
          } label: {
            // 按鈕樣式
            HStack {
              Text(option.text)
                .font(
                  Font.custom("FakePearl", size: 20)
                    .weight(.regular)
                )
                .lineSpacing(24 * 0.4)
                .foregroundColor(.cookie900)
                .frame(maxWidth: .infinity, alignment: .topLeading)
              Spacer()
            }
          }
          .buttonStyle(OptionButtonStyle())
          
        }

        // 退出測驗
        Button {
          showAlert = true
        } label: {
          Text("退出測驗")
            .font(
              Font.custom("FakePearl", size: 20)
              .weight(.regular)
            )
            .lineSpacing(24 * 0.4)
            .foregroundColor(.cookie900.opacity(0.6))
            .padding(.vertical, 8)
        }
        .alert("要回到首頁嗎？", isPresented: $showAlert) {
          Button("忍痛離開", role: .destructive) {
            gameState = .start     // 回到首頁
          }
          Button("繼續作答", role: .cancel) { }
        } message: {
          Text("現在返回將不會保存這次的測驗進度。")
        }

      }



    }
    .padding(.top, 28)
  }

  // func：點選選項後進行的計算
  private func optionHandler(_ option: Option) { // '_' 呼叫 function 的時候不用寫參數名稱
    // 將選項對應的動物加一分
    let type = option.animal
    // 如果 dictionary 中還沒有這個 value，預設值為 0
    scores[type, default: 0] += 1

    // 判斷是否還有下一題
    if currentIndex < questions.count - 1 {
      currentIndex += 1 // 進入下一題
    } else {
      calculateFinalResult()
    }
  }

  // func：計算積分最高的動物
  private func calculateFinalResult() {
    // 找出積分最高的動物，設為 finalResult
    let highest = scores.max(by: { $0.value < $1.value })

    // 安全打開 highest
    if let highest = highest {
      let winnerType = highest.key  // 取得動物類型

      // 拿到這個動物的完整資料
      if let profile = animalProfiles[winnerType] {
        finalResult = profile
        gameState = .result // 跳轉到結尾畫面
      }

    }

//    if let (winnerType, _) = scores.max(by: { $0.value < $1.value }),
//       let profile = animalProfiles[winnerType] {
//
//      finalResult = profile
//    }
  }

  // func：再玩一次
  private func restartQuiz() {
    questions = quizQuestions.shuffled()
    currentIndex = 0
    scores = Dictionary(uniqueKeysWithValues: AnimalType.allCases.map { ($0, 0) })
    finalResult = nil
    gameState = .quiz
  }
}

#Preview {
    ContentView()
}
