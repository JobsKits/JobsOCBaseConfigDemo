#  ImageNumberView

## 🔥 <span id="前言">前言</span>

> 当前总行数：7（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

    // Data -> View
    UIViewModel *viewModel = UIViewModel.new;
    viewModel.text = @"123.99";
    self.dataMutArr = [self translateToArr:viewModel.text.floatValue
                         saveBitAfterPoint:2];
    self.imageNumberView.jobsRichViewByModel(self.dataMutArr);
