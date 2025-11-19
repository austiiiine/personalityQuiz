// 十題題目
let quizQuestions: [Question] = [

  Question(
    text: "假日早上 9 點，你會在哪？",
    options: [
      Option(text: "還在睡", animal: .panda),
      Option(text: "咖啡廳開始一天", animal: .cat),
      Option(text: "跟朋友約早午餐", animal: .puppy),
      Option(text: "打開電腦打算把待辦清完", animal: .penguin)
    ]
  ),

  Question(
    text: "如果今天很累，你最想怎麼恢復能量？",
    options: [
      Option(text: "一個人躺著追劇", animal: .cat),
      Option(text: "吃點好吃的", animal: .panda),
      Option(text: "聊天、抱抱、被陪伴", animal: .puppy),
      Option(text: "出去散散步或吹風", animal: .rabbit)
    ]
  ),

  Question(
    text: "朋友最常說你像哪種人？",
    options: [
      Option(text: "看起來冷但熟了很好笑", animal: .fox),
      Option(text: "佛系、沒在生氣", animal: .panda),
      Option(text: "有活力又好相處", animal: .puppy),
      Option(text: "走自己的節奏", animal: .penguin)
    ]
  ),

  Question(
    text: "你最怕哪種狀態？",
    options: [
      Option(text: "被誤解", animal: .rabbit),
      Option(text: "被逼得太快", animal: .panda),
      Option(text: "讓別人失望", animal: .puppy),
      Option(text: "環境太吵雜或太混亂", animal: .cat)
    ]
  ),

  Question(
    text: "面對一件大專案，你的形式風格是？",
    options: [
      Option(text: "觀察一輪再開始", animal: .fox),
      Option(text: "一點一點慢慢累積", animal: .rabbit),
      Option(text: "找人一起合作", animal: .puppy),
      Option(text: "很快就想好全局架構", animal: .penguin)
    ]
  ),

  Question(
    text: "你最想收到朋友的哪種稱讚？",
    options: [
      Option(text: "你真的很聰明", animal: .fox),
      Option(text: "跟你在一起好舒服", animal: .panda),
      Option(text: "你超溫暖", animal: .puppy),
      Option(text: "你做事很穩", animal: .penguin)
    ]
  ),

  Question(
    text: "在陌生場合，你通常會⋯",
    options: [
      Option(text: "靜靜觀察大家", animal: .fox),
      Option(text: "找一個角落先待著", animal: .cat),
      Option(text: "很快就能聊天", animal: .puppy),
      Option(text: "看氣氛決定", animal: .rabbit)
    ]
  ),

  Question(
    text: "遇到壓力時，你的第一反應是？",
    options: [
      Option(text: "冷靜分析", animal: .penguin),
      Option(text: "躲起來休息", animal: .cat),
      Option(text: "找人陪你", animal: .puppy),
      Option(text: "一步步慢慢做", animal: .rabbit)
    ]
  ),

  Question(
    text: "你的快樂來源是？",
    options: [
      Option(text: "靈感突然來了", animal: .fox),
      Option(text: "生活的小確幸", animal: .panda),
      Option(text: "跟喜歡的人在一起", animal: .puppy),
      Option(text: "實現一個小目標", animal: .penguin)
    ]
  ),

  Question(
    text: "如果你可以選一個超能力，你會選？",
    options: [
      Option(text: "預知危險", animal: .fox),
      Option(text: "什麼都能變小變可愛", animal: .rabbit),
      Option(text: "治癒他人", animal: .panda),
      Option(text: "極限耐力", animal: .penguin)
    ]
  ),
  Question(
    text: "遇到不熟的人時，你通常會？",
    options: [
      Option(text: "先觀察一下再決定怎麼互動", animal: .cat),
      Option(text: "努力保持禮貌，溫柔開場", animal: .rabbit),
      Option(text: "露出害羞微笑但不太主動", animal: .puppy),
      Option(text: "等對方先開口，慢慢熟起來", animal: .penguin)
    ]
  ),

  Question(
    text: "如果今天不用上課／上班，你最想做的是？",
    options: [
      Option(text: "窩在家恢復能量", animal: .cat),
      Option(text: "整理房間或規劃行程", animal: .rabbit),
      Option(text: "和喜歡的人一起出去走走", animal: .puppy),
      Option(text: "追劇耍廢一整天", animal: .panda)
    ]
  ),

  Question(
    text: "和朋友發生小摩擦時，你會？",
    options: [
      Option(text: "先冷靜整理想法再說", animal: .penguin),
      Option(text: "真誠聊聊，把心裡話講清楚", animal: .rabbit),
      Option(text: "覺得委屈但等對方先找你", animal: .puppy),
      Option(text: "想趕快和好、不喜歡有心結", animal: .panda)
    ]
  ),

  Question(
    text: "老師／主管突然指派新的挑戰任務，你的反應是？",
    options: [
      Option(text: "壓力大，但會默默把它做完", animal: .cat),
      Option(text: "馬上查資料想做到最好", animal: .rabbit),
      Option(text: "需要一點精神支持後開始做", animal: .puppy),
      Option(text: "覺得有趣，想試試看", animal: .fox)
    ]
  ),

  Question(
    text: "在聚會上，你通常是？",
    options: [
      Option(text: "舒服聊天、不特別搶眼", animal: .cat),
      Option(text: "照顧氣氛，讓大家放鬆", animal: .rabbit),
      Option(text: "聽朋友講故事聽得很開心", animal: .puppy),
      Option(text: "待在角落默默觀察大家", animal: .penguin)
    ]
  ),

  Question(
    text: "遇到需要做決定的狀況，你會？",
    options: [
      Option(text: "多想一下再動作", animal: .cat),
      Option(text: "整理資訊、有邏輯地比較", animal: .penguin),
      Option(text: "問問朋友的意見", animal: .puppy),
      Option(text: "憑直覺快速選擇", animal: .fox)
    ]
  )
]


// 測驗結果資料
// 因為需要透過結果的 AnimalType 搜尋某種結果的其他資訊，所以用 dictionary 而不是用 array
let animalProfiles: [AnimalType: AnimalResult] = [

  .fox: AnimalResult(
    type: .fox,
    adjectives: ["聰明", "反應快", "觀察力強"],
    slogan: "反應快又精準，說的話往往是重點",
    analysis: "你是靈活又直覺的人，擅長掌握細節，也比大家更能察覺氣氛中的變化。你看起來輕鬆，但腦袋運轉速度比誰都快，不吵、不浮誇，但非常可靠。"
  ),

  .cat: AnimalResult(
    type: .cat,
    adjectives: ["慵懶", "敏感", "獨立"],
    slogan: "能量要省著用，舒適才是最高原則",
    analysis: "你需要自己的步調和空間。你對環境敏感，但不會吵鬧；你外表安靜，內心卻充滿想法。你不是高冷，你只是尊重自己的能量。"
  ),

  .puppy: AnimalResult(
    type: .puppy,
    adjectives: ["親切", "溫暖", "外向"],
    slogan: "一出現世界的亮度就自動＋20！",
    analysis: "你的溫暖是天生的。你真心對人好，也喜歡讓大家開心。你是團體中的亮點、朋友中的能量源，只要你在，世界就不會太糟。"
  ),

  .panda: AnimalResult(
    type: .panda,
    adjectives: ["軟萌", "佛系", "無害"],
    slogan: "世界很吵但步調不必跟著跑",
    analysis: "你有自己的生活節奏，不在乎競爭，不愛勉強自己。你柔軟的能量讓身邊的人覺得安心。你是療癒系存在，也比大家想像的更有韌性。"
  ),

  .rabbit: AnimalResult(
    type: .rabbit,
    adjectives: ["細膩", "努力", "溫柔"],
    slogan: "溫柔的力量比想像中更堅韌",
    analysis: "你容易緊張，也容易心軟，但這讓你比別人更細心、更負責。你不會強勢，但會在重要時刻站出來。你的溫柔不是弱，是你的武器。"
  ),

  .penguin: AnimalResult(
    type: .penguin,
    adjectives: ["踏實", "耐心", "穩定"],
    slogan: "腳步穩才能走遠，耐心是你的底氣",
    analysis: "你不急躁，不焦慮，你相信穩定的力量。你很能扛事、能吃苦、能調節自己。你是身邊最可靠的人之一，也是長期努力型的高手。"
  )
]
