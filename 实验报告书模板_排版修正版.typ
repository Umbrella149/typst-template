#import "@preview/cuti:0.4.0": show-cn-fakebold
#set document(title: "学生实验报告书", author: "")
#show: show-cn-fakebold

// 填写内容：封面与正文共用课程名称。
#let 学号 = ""
#let 实验课成绩 = ""
#let 课程名称 = ""
#let 学院 = ""
#let 指导教师 = ""
#let 姓名 = ""
#let 专业班级 = ""
#let 学年学期 = ""

#let 页边距 = (top: 25.4mm, bottom: 25.4mm, left: 31.75mm, right: 31.75mm)
#let 正文宽 = 154.551944mm
#set text(font: ("SimSun", "SimHei"), size: 10.5pt, lang: "zh", top-edge: 0.8em, bottom-edge: -0.2em)
#set par(leading: 5.1pt, spacing: 5.1pt, justify: true)

// 封面位置按纸张左上角计量，避免与页边距混淆。
#let 定位(x, y, body) = place(top + left, dx: x - 31.75mm, dy: y - 25.4mm, body)
#page(paper: "a4", margin: 页边距)[
  #set par(justify: false, spacing: 0pt)
  #定位(29.845mm, 30.992mm)[
    #table(
      columns: (26.82875mm, 29.05125mm, 29.05125mm, 29.05125mm),
      rows: 5.856mm,
      stroke: 0.5pt,
      align: center + horizon,
      inset: (x: 1.905mm, y: 0pt),
      text(font: "SimHei", weight: "bold")[学生学号],
      [#学号],
      text(font: "SimHei", weight: "bold")[实验课成绩],
      [#实验课成绩],
    )
  ]
  #定位(79.375mm, 53.093mm)[
    #image("assets/武汉理工大学.jpeg", width: 59.2666667mm, height: 13.7583333mm, fit: "stretch")
  ]
  #定位(0mm, 75.15mm)[
    #block(width: 210mm)[
      #align(center)[#text(
        font: "SimSun",
        size: 26pt,
        weight: "bold",
        top-edge: "bounds",
        bottom-edge: "bounds",
      )[学 生 实 验 报 告 书]]
    ]
  ]
  #定位(53.485625mm, 146.915mm)[
    #set text(font: "SimSun", size: 14pt, weight: "bold")
    #table(
      columns: (36.618333mm, 66.410417mm),
      rows: (11.183mm,) * 5,
      stroke: (x, y) => if x == 1 { (bottom: 0.5pt) } else { none },
      inset: (x: 1.905mm, y: 0pt),
      align: center + horizon,
      [实验课程名称], [#课程名称],
      [开 课 学 院], [#学院],
      [指导老师姓名], [#指导教师],
      [学 生 姓 名], [#姓名],
      [学生专业班级], [#专业班级],
    )
  ]
  #定位(0mm, 239mm)[
    #block(width: 210mm)[#align(center)[#text(size: 15pt)[#学年学期]]]
  ]
]

// 第一部分：信息表与正文共用边界。保留当前模板的文字。
#page(paper: "a4", margin: 页边距)[
  #v(3.7mm)
  #block(above: 0pt, below: 2mm)[
    #text(font: "SimHei", size: 15pt)[实验课程名称：]
    #box(width: 30mm, stroke: (bottom: 0.5pt), inset: (bottom: 1pt))[#课程名称]
  ]
  #move(dx: -1.905mm)[
    #block(width: 正文宽, above: 0pt, below: 0pt)[
      #table(
        columns: (30.48mm, 21.025556mm, 25.752778mm, 25.752778mm, 22.718889mm, 28.821943mm),
        rows: (7.972778mm, 8.09625mm, 7.919861mm),
        stroke: 0.5pt,
        inset: (x: 1.905mm, y: 0pt),
        align: center + horizon,
        [#set text(font: "SimHei"); 实验项目名称],
        table.cell(colspan: 3)[#set text(font: "SimHei"); 这里写名称],
        [#set text(font: "SimHei"); 实验成绩], [],
        [#set text(font: "SimHei"); 实验者], [],
        [#set text(font: "SimHei"); 专业班级], [],
        [#set text(font: "SimHei"); 组别], [],
        [#set text(font: "SimHei"); 同组者], table.cell(colspan: 3)[],
        [#set text(font: "SimHei"); 实验日期], [#set text(font: "SimHei"); 年  月  日],
      )
      // 固定留白用于空白报告。填写长篇正文时可将 height 改为 auto。
      #block(
        width: 正文宽,
        height: 200.554167mm,
        breakable: true,
        stroke: (left: 0.5pt, right: 0.5pt, bottom: 0.5pt),
        inset: (x: 1.905mm, y: 0pt),
        above: 0pt,
        below: 0pt,
      )[
        #v(3mm)
        #block(above: 0pt, below: 3mm, sticky: true)[
          #text(font: "SimHei", size: 15pt)[第一部分：实验分析与设计]（可加页）
        ]
        一、实验内容描述（问题域描述）

        // 在下面填写正文。
        #v(1fr)
        二、实验基本原理与设计（包括实验方案设计，实验手段的确定，试验步骤等，用硬件逻辑或者算法描述）

        // 在下面填写正文。
        #v(1fr)
        三、主要仪器设备及耗材

        // 在下面填写正文。
        #v(0.65fr)
      ]
    ]
  ]
]

// 第二部分独立成页。填写长篇正文时可将下方 height 改为 auto。
#page(paper: "a4", margin: 页边距)[
  #move(dx: -1.905mm)[
    #block(
      width: 154.569583mm,
      height: 247.17375mm,
      breakable: true,
      stroke: 0.5pt,
      inset: (x: 1.905mm, y: 0pt),
      above: 0pt,
      below: 0pt,
    )[
      #v(3mm)
      #block(above: 0pt, below: 3mm, sticky: true)[
        #text(font: "SimHei", size: 16pt)[第二部分：实验调试与结果分析]（可加页）
      ]
      一、调试过程（包括调试方法描述、实验数据记录，实验现象记录，实验过程发现的问题等）

      // 在下面填写正文。
      #v(1.6fr)
      二、实验结果及分析（包括结果描述、实验现象分析、影响因素讨论、综合分析和结论等）

      // 在下面填写正文。
      #v(0.8fr)
      三、实验小结、建议及体会

      // 在下面填写正文。
      #v(0.5fr)
    ]
  ]
]
