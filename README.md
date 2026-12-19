# ExamQuestionType

一个面向英语试题的 iOS 富文本解析与原生作答示例项目。数据源来自富文本内容，客户端解析其中的结构、样式和作答标记，展示对应的题面，并收集用户答案。

## 题型示例

以下列出各题型的输入内容与展示截图，便于对照解析效果。

### 填空题型实现
```
<p>        Tu Youyou was awarded with Nobel Prize for Physiology or Medicine in 2015, because she has discovered artemisinin, which（1）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>(use) as a crucial new treatment for malaria to save millions of people.</p><p>        Born in Ningbo, China, she graduated（2）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>Peking University Medical School in 1955. She was among the first researchers（3）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>(choose) for the objective of discovering a new treatment for malaria. At first, she went to Hainan because there was more malaria（4）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>(patient). When she headed the project in 1969, she decided to find traditional（5）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>(botany) treatments for the disease, so her team examined over 2, 000 old medical texts and evaluated 280, 000 plants, from（6）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>they tested 380 distinct ancient Chinese medical treatments.</p>
```
实现效果⬇
![填空素材1](https://github.com/Howard-SSS/ExamQuestionType/blob/master/%E5%A1%AB%E7%A9%BA%E7%B4%A0%E6%9D%901.png?raw=true)
并且支持`<img>`标签解析，比如这样
![填空素材2](https://github.com/Howard-SSS/ExamQuestionType/blob/master/%E5%A1%AB%E7%A9%BA%E7%B4%A0%E6%9D%902.png?raw=true)

### 选择填空题型实现
```
<p>        It is an honor for me to give this speech as one of the graduating students and welcome you to this special Graduating Ceremony 2020 in Tsinghua University.</p><p>        This is a （1）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>moment. We are stepping up to another period of our lives at a time of great hardship and global （2）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>. Tsinghua keeps in mind its global family, and hopes this ceremony will help （3）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>sad memories, refresh beautiful ones and （4）<blk mlen=\"3\"  mstyle=\"underline\" ></blk>more wonderful memories into our lives.</p>
```
实现效果⬇
![选择填空素材1](https://github.com/Howard-SSS/ExamQuestionType/blob/master/%E9%80%89%E6%8B%A9%E5%A1%AB%E7%A9%BA%E7%B4%A0%E6%9D%901.png?raw=true)

### 表格填空题型实现
```
<table border=\"1\"><tbody><tr><td rowspan=\"6\" width=\"62\"><p>Kate</p></td><td width=\"252\"><p>How old is she?</p></td><td width=\"239\"><p>12.</p></td></tr><tr><td width=\"252\"><p>What is her favorite sport?</p></td><td width=\"239\"><p>Swimming.</p></td></tr><tr><td width=\"252\"><p><blk></blk> <blk></blk> has she been doing the sport?</p></td><td width=\"239\"><p>6 years.</p></td></tr><tr><td width=\"252\"><p>Why does she like it?</p></td><td width=\"239\"><p>Because her <blk></blk> <blk></blk> is Zhang Yufei.</p></td></tr><tr><td width=\"252\"><p>What\'s her goal?</p></td><td width=\"239\"><p>To be a <blk></blk> swimmer.</p></td></tr><tr><td width=\"252\"><p>What will she do in the future?</p></td><td width=\"239\"><p>Try <blk></blk> and <blk></blk>.</p></td></tr></tbody></table>
```
实现效果⬇
![表格填空素材1](https://github.com/Howard-SSS/ExamQuestionType/blob/master/%E8%A1%A8%E6%A0%BC%E5%A1%AB%E7%A9%BA%E7%B4%A0%E6%9D%902.png?raw=true)

### 单项选择题型实现
```
<p>Celeste Ng\'s latest book, ___ plot is quite new and original, has received a lot of attention.</p>
```
实现效果⬇
![选择素材1](https://github.com/Howard-SSS/ExamQuestionType/blob/master/%E9%80%89%E6%8B%A9%E7%B4%A0%E6%9D%901.png?raw=true)

### 作文题型实现
```
<p>请你以你校学生会的名义写一则关于成立英语阅读俱乐部（English book club）的英语通知，内容包括：</p><p>1.阅读在生活中的重要性；</p><p>2.成立英语阅读俱乐部的目的；</p><p>3.欢迎报名参加及提供建议。</p><p>注意：</p><p>1.词数100左右；</p><p>2.可以适当增加细节，以使行文连贯；</p><table border=\"1\"><tbody><tr><td rowspan=\"6\" width=\"62\"><p>Kate</p></td><td width=\"252\"><p>How old is she?</p></td><td width=\"239\"><p>12.</p></td></tr><tr><td width=\"252\"><p>What is her favorite sport?</p></td><td width=\"239\"><p>Swimming.</p></td></tr><tr><td width=\"252\"><p>How long has she been doing the sport?</p></td><td width=\"239\"><p><u>       </u> years.</p></td></tr><tr><td width=\"252\"><p>Why does she like it?</p></td><td width=\"239\"><p>Because her <u>   </u><u>   </u> is Zhang Yufei.</p></td></tr><tr><td width=\"252\"><p>What\'s her goal?</p></td><td width=\"239\"><p>To be a <u>        </u> swimmer.</p></td></tr><tr><td width=\"252\"><p>What will she do in the future?</p></td><td width=\"239\"><p>Try <u>       </u> and <u>       </u>.</p></td></tr></tbody></table><p></p><p>转述开头：Kate is twelve years old.</p><p><blk mlen=\"3\"  mstyle=\"underline\" ></blk></p>
```
实现效果⬇
![作文素材1](https://github.com/Howard-SSS/ExamQuestionType/blob/master/%E4%BD%9C%E6%96%87%E8%A7%A3%E6%9E%901.png?raw=true)

## 核心特性

- **HTML 解析与模型化**：解析服务器提供的 HTML，识别段落、图片、表格及作答标记，生成对应的内容模型，连接题目数据与原生界面。
- **复杂表格解析与排版**：处理 `rowspan`、`colspan` 等合并关系，计算单元格位置和内容尺寸，将 HTML 表格转换为可交互的原生表格。
- **富文本中的嵌入式作答**：将 `<blk>` 标记转换为题干中的可点击空位或作文输入区，让用户直接在题目内容中完成填空、选择和文本输入。
- **多题型组合渲染**：通过题目节点与子题结构组织独立题、阅读理解和完形填空，复用文本、图片、表格和作答组件，按题型生成不同题面。

## 重要组成

- [HTMLDocument](ExamQuestionType/Resovler/HTMLDocument.swift)：封装 libxml2，将 HTML 解析为节点树，通过 `HTMLNode` 提供标签、文本、属性和父子节点的访问接口。

- [QueContentResolver](ExamQuestionType/Resovler/QueContentResolver.swift)：题面解析器，遍历段落、图片、表格与作答标记，生成对应内容模型，并合并相邻的描述文本。

- **模型层**：

  - [QueContentDescribeModel](ExamQuestionType/Model/QueContentDescribeModel.swift) 将 HTML 描述文本转换为富文本，处理行距、段落对齐和行内样式。
  - [QueContentImgModel](ExamQuestionType/Model/QueContentImgModel.swift) 保存独立图片的 URL 和可选尺寸，供图片 Cell 展示。
  - [QueContentFillBlankModel](ExamQuestionType/Model/QueContentFillBlankModel.swift)：将空位转换为可点击的富文本片段，管理焦点、答案索引、答案回写与结果展示；选择填空模型继承并复用其能力。
  - [QueContentTableModel](ExamQuestionType/Model/QueContentTableModel.swift) 封装 `TableModel` 的解析结果，为表格 Cell 提供行列、合并关系及单元格布局数据。
  - [QueContentEssayModel](ExamQuestionType/Model/QueContentEssayModel.swift) 对应一个作文作答区域，按答案索引读取和回写作答文本，并估算内容展示高度。

  模型层负责组织文字、图片、表格、填空、作文和选项的展示数据及作答状态。

- **Cell 展示层**

  - [QueContentDescribeCell](ExamQuestionType/Cell/QueContentDescribeCell.swift) 展示 `QueContentDescribeModel` 生成的富文本。
  - [QueContentImgCell](ExamQuestionType/Cell/QueContentImgCell.swift) 根据 `QueContentImgModel` 加载图片，并按可用宽度调整显示尺寸。
  - [QueContentFillBlankCell](ExamQuestionType/Cell/QueContentFillBlankCell.swift) 展示 `QueContentFillBlankModel` 生成的题干和可点击空位，处理答案输入。
  - [QueContentTableCell](ExamQuestionType/Cell/QueContentTableCell.swift) 使用集合视图展示 `QueContentTableModel` 的表格，协调表格内的填空交互和**高度更新**。
  - [QueContentEssayCell](ExamQuestionType/Cell/QueContentEssayCell.swift) 展示 `QueContentEssayModel` 对应的作文输入区，将编辑内容写回模型并**更新高度**。

## 模块流程

```mermaid
flowchart TD
    A["题目数据<br/>富文本、题型、选项、子题"] --> B["题目模型<br/>QuestionCategory / QuestionNode"]
    B --> C["按题型解析<br/>QueContentResolver 与各内容模型"]
    C --> D["文本与图片<br/>样式转换、图片解析"]
    C --> E["表格<br/>行列解析、合并单元格、尺寸计算"]
    C --> F["作答标记与选项<br/>填空、选择、作文解析"]
    D --> G["内容模型<br/>QueContentModel"]
    E --> G
    F --> G
    G --> H["原生题面展示<br/>QueDetailViewController + 各类 Cell"]
    H --> I["用户作答"]
    I --> J["内容模型处理输入<br/>写回 QuestionNode.userAnswers"]
    J --> K["更新答案展示与内容布局"]
    K --> H
```

## 实现流程

### HTML 解析与模型构建

1. **第一代正则解析引擎**：通过正则表达式匹配 HTML 标签并提取内部内容，遇到嵌套标签时继续递归匹配，将拆解出的文字、图片和作答区域整理为内容模型，先验证题目拆解与原生展示流程。
   1. **识别复杂标签的匹配问题**：运行测试时发现，部分题目存在段落被下划线标签包裹等特殊嵌套，以及同一层级连续出现相同标签的情况，容易造成匹配范围错位。继续补充正则规则会使表达式难以设计和维护，因此改用能够表达标签层级关系的解析方式。

2. **第二代节点树解析引擎**：使用 libxml2 将 HTML 解析为节点树，按节点的先后顺序递归访问，根据文本节点和元素节点分别处理内容。通过树结构区分父子关系和同级节点，减少依赖正则表达式推断标签范围的问题。
   1. **按内容类型构建模型**：根据解析结果生成文本、图片、填空、作文、表格和选择填空等模型，并将题目提供的音频、视频整理为对应模型。各类内容按原有顺序组合，为后续混合排版提供统一的数据来源。

   2. **保留源数据与作答记录**：内容模型既保存展示所需的源数据，也维护对应的作答记录，使展示位置与答案建立关联。后续输入答案、恢复已有作答及展示评审样式时，均使用对应模型中的数据。


### 内容模型与原生单元组合

为不同内容模型配置对应的原生展示单元，通过列表按顺序组合题目内容、作答区域与音视频。将内容解析和界面展示分开，使同一套模型能够用于练习、答题结果和错题本等场景。

### 文本样式（QueContentDescribeModel+QueContentDescribeCell）

1. **生成基础富文本**：按节点顺序递归读取文字，将文本节点转换为富文本，并设置默认字体、基线偏移、行距和段间距，为题干提供统一的基础排版。

2. **叠加标签样式**：处理元素节点时，先合并子节点生成的富文本，再根据当前标签叠加样式：`<u>` 对应下划线，`<i>`、`<em>` 对应斜体，`<b>`、`<strong>` 对应加粗，`<a>` 对应链接外观。嵌套标签的样式作用于各自覆盖的文本范围，例如 `<b><u>重点内容</u></b>` 同时呈现加粗和下划线。

3. **处理上下标与换行**：根据 `<sup>`、`<sub>` 分别生成上标、下标，调整文字的字号和基线位置；将 `<br>` 转换为换行内容，遇到 `<blk>` 时生成对应文本占位，保持原文的阅读顺序和结构。

4. **应用段落对齐**：读取元素的 `align` 属性，为对应段落设置对齐方式，例如 `<p align="left">` 左对齐、`<p align="right">` 右对齐、`<p align="center">` 居中。完成样式组合后，通过原生文本标签展示，保留题干中的文字强调和段落排版。

### 图片展示（QueContentImgModel+QueContentImgCell）

图片保留资源地址及可选尺寸，通过原生图片视图异步加载展示。

### 填空作答（QueContentFillBlankModel+QueContentFillBlankCell）

1. **组合题干与作答区域**：按原文顺序递归处理文字、图片和填空节点，将文字转换为富文本，`<img>` 转换为图片附件，`<blk>` 生成带下划线的作答区域。例如 `<p>I am <blk></blk>.</p>` 会在句中保留可作答的空位。

2. **关联填空位置与答案**：按照 `<blk>` 出现的顺序编号，分别维护全文内容和各个填空的富文本，并通过富文本的 `.link` 属性绑定 `blank:序号` 形式的可点击标记。通过编号关联展示位置和作答记录，确保点击、输入和答案更新对应同一个空。

3. **展示填空状态与切换焦点**：未作答时显示占位内容和编辑图标，已有答案时直接展示答案。题干使用不可直接编辑的文本视图，点击填空后切换当前作答位置，并将对应下划线变为蓝色，提示正在编辑的空。

4. **回写答案与展示结果**：将输入内容按填空编号保存到对应模型，更新题干中该空的展示内容。作答页和结果页使用同一份答案数据，提交后结合评审信息展示作答结果，保持填空位置与答案对应。

### 作文作答（QueContentEssayModel+QueContentEssayCell）

1. **拆分独立作答区域**：识别作文题中的 `<blk>`，将其拆分为独立文本输入单元，与题干内容分别展示，为作文提供完整的输入区域。

2. **恢复与回写作文答案**：根据作答位置读取题目模型中的已有答案并展示，输入内容按对应位置回写到模型，供后续恢复和提交使用。

3. **复用答案展示结果**：结果页读取同一份作文答案，并结合评审信息展示作答结果，保持输入内容与提交后的展示一致。

### 表格解析与合并单元格布局（QueContentTableModel+QueContentTableCell）

1. **建立表格层级**：使用 libxml2 解析 `<table>`，识别 `<thead>` 等表格分组、`<tr>` 行以及 `<th>`、`<td>` 单元格，按原文顺序建立模型层级。读取单元格的 `rowspan`、`colspan` 属性，分别记录跨行数和跨列数，为后续确定位置和占用范围提供依据。

2. **解析单元格内容**：继续递归处理 `<th>`、`<td>` 内部的文字、`<img>` 图片和 `<blk>` 填空，生成用于展示与作答的富文本。例如 `<td>Name: <blk></blk></td>` 会在单元格内展示文字和对应作答区域，填空同样关联作答记录。

3. **实现跨行跨列功能**：根据 `rowspan` 使用数组记录各列剩余的跨行占用，逐行排列时跳过已占位置，并根据 `colspan` 寻找连续可用列，确定起始行列并登记占用范围。例如 `<td rowspan="2" colspan="3">内容</td>` 表示该单元格覆盖 2 行、3 列。每行处理结束后统一递减占用计数，使合并单元格在覆盖范围内保留位置，避免单元格重叠。

4. **原生展示表格布局**：根据单元格的起始位置与合并范围完成布局，通过原生集合视图展示表格，再将整个表格单元放入题目列表，与题干、图片和其他作答内容组合展示。
