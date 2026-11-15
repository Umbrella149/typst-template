#set document(title: "学生实验报告书", author: "")

// 这里是第一页的代码：封面
// page_1
#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 15mm, left: 31.7mm, right: 23.7mm),
)[
  #set text(font: ("SimSun", "Noto Serif CJK SC"), size: 10.5pt, lang: "zh")
  #set par(leading: 4.3pt, spacing: 0pt, justify: false)

  // 封面填写项，可直接修改引号内的文字。
  #let 学号 = ""
  #let 实验课成绩 = ""
  #let 课程名称 = ""
  #let 学院 = ""
  #let 指导教师 = ""
  #let 姓名 = ""
  #let 专业班级 = ""
  #let 学年学期 = ""

  // 封面使用固定位置，以保留原模板的大面积留白。
  #place(top + left, dy: 10.5mm)[
    #table(
      columns: (23.55mm,) * 4,
      rows: 9mm,
      stroke: 0.5pt,
      align: center + horizon,
      inset: 2pt,
      text(font: "Noto Sans CJK SC")[学生学号], [#学号], text(font: "Noto Sans CJK SC")[实验课成绩], [#实验课成绩],
    )
  ]
  #place(top + left, dy: 54.5mm, dx: -31.7mm)[
    #block(width: 210mm)[
      #align(center)[#text(size: 26pt, weight: "bold")[武汉理工大学]]
      #v(7mm)
      #align(center)[#text(size: 24pt, weight: "bold")[学 生 实 验 报 告 书]]
    ]
  ]
  #place(top + left, dx: 11mm, dy: 141mm)[
    #set text(font: "Noto Sans CJK SC", size: 15pt, weight: "bold")
    #table(
      columns: (37mm, 70mm),
      rows: (11mm,) * 5,
      stroke: none,
      inset: 0pt,
      align: left + horizon,
      [实验课程名称], [#underline(offset: 3pt)[#h(12mm)#课程名称#h(2mm)]],
      [开 课 学 院], [#underline(offset: 3pt)[#h(12mm)#学院#h(2mm)]],
      [指导老师姓名], [#underline(offset: 3pt)[#h(12mm)#指导教师#h(2mm)]],
      [学 生 姓 名], [#underline(offset: 3pt)[#h(12mm)#姓名#h(2mm)]],
      [学生专业班级], [#underline(offset: 3pt)[#h(12mm)#专业班级#h(2mm)]],
    )
  ]
  #place(top + left, dy: 229mm, dx: -31.7mm)[
    #block(width: 210mm)[#align(center)[#text(size: 15pt)[#学年学期]]]
  ]
]

// following-pages
#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 15mm, left: 31.7mm, right: 23.7mm),
)[
  #set text(font: ("SimSun", "Noto Serif CJK SC"), size: 10.5pt, lang: "zh")
  #set par(leading: 4.3pt, spacing: 4.3pt, justify: false)

  #let 课程名称 = ""
  #block(below: 2mm)[
    #text(font: "Noto Sans CJK SC", size: 15pt)[实验课程名称：]
    #underline(offset: 3pt)[#text(size: 15pt)[#课程名称#h(30mm)]]
  ]
  // 信息表与下面的正文属于同一个方框，跨页后继续绘制边框。
  #block(width: 100%, breakable: true, stroke: 0.5pt, inset: 0pt, above: 0pt, below: 0pt)[
    #table(
      columns: (1728fr, 1192fr, 1460fr, 1460fr, 1288fr, 1634fr),
      rows: (8mm, 8.1mm, 7.9mm),
      stroke: 0.5pt,
      inset: 2pt,
      align: center + horizon,
      [#set text(font: "Noto Sans CJK SC"); 实验项目名称],
      table.cell(colspan: 3)[#set text(font: "Noto Sans CJK SC"); 基于华为云的系统分析],
      [#set text(font: "Noto Sans CJK SC"); 实验成绩], [],
      [#set text(font: "Noto Sans CJK SC"); 实验者], [],
      [#set text(font: "Noto Sans CJK SC"); 专业班级], [],
      [#set text(font: "Noto Sans CJK SC"); 组别], [],
      [#set text(font: "Noto Sans CJK SC"); 同组者], table.cell(colspan: 3)[],
      [#set text(font: "Noto Sans CJK SC"); 实验日期],
      [#set text(font: "Noto Sans CJK SC"); 年  月  日],
    )
    #block(breakable: true, inset: (x: 2mm, y: 3mm), above: 0pt, below: 0pt)[
      // 从这里开始直接写正文；空行分段，反斜杠强制换行。
      // 不需要计算字数或页数，不需要为每页另建 page。
      #set text(
        font: "SimSun",
        size: 10.5pt,
        top-edge: 0.8em,
        bottom-edge: -0.2em,
      )

      #set par(
        leading: 5.1pt,
        spacing: 5.1pt,
        justify: false,
      )
      #block(above: 0pt, below: 6mm, sticky: true)[
        #text(font: "Noto Sans CJK SC", size: 15pt)[
          第一部分：实验分析与设计
        ]（可加页）
      ]// 标题单独写

      一、实验内容描述（问题域描述）\
      // 在下面填写正文，可使用 wish.typ 中的写法：
      // #h(2em)中文\
      // #h(2em)中文

      二、实验基本原理与设计（包括实验方案设计，实验手段的确定，试验步骤等，用硬件逻辑或者算法描述） \
      // 在下面填写正文。

      三、主要仪器设备及耗材
      \ \
      // 在下面填写正文。
      #block(above: 0pt, below: 6mm, sticky: true)[
        #text(font: "Noto Sans CJK SC", size: 15pt)[
          第二部分：实验调试与结果分析
        ]（可加页）
      ]// 标题单独写

      一、调试过程（包括调试方法描述、实验数据记录，实验现象记录，实验过程发现的问题等）


      // 在下面填写正文。

      二、实验结果及分析（包括结果描述、实验现象分析、影响因素讨论、综合分析和结论等）

      // 在下面填写正文。

      三、实验小结、建议及体会

      // 在下面填写正文。

      // 将最后一页的边框延伸到页底。
      #v(1fr)
    ]
  ]
]
