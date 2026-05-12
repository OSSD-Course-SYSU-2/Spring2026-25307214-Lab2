import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

@Entry
@Component
struct Index {
  // 按钮点击事件处理函数
  handleGomokuClick(): void {
    console.info('五子棋模式被点击');
    // 直接跳转到五子棋技能分配页面
    router.pushUrl({
      url: 'pages/GomokuSkillAllocation',
      params: {
        mode: 'gomoku'
      }
    }).then(() => {
      console.info('跳转到五子棋技能分配页面成功');
    }).catch((err: Error) => {
      console.error('跳转失败:', err);
      promptAction.showToast({
        message: '页面跳转失败，请重试',
        duration: 2000
      });
    });
  }

  handleBilliardsClick(): void {
    console.info('台球模式被点击');
    // 跳转到台球模式页面
    router.pushUrl({
      url: 'pages/BilliardsMode',
      params: {
        mode: 'billiards'
      }
    }).then(() => {
      console.info('跳转到台球模式页面成功');
    }).catch((err: Error) => {
      console.error('跳转失败:', err);
      promptAction.showToast({
        message: '页面跳转失败，请重试',
        duration: 2000
      });
    });
  }

  handleCustomClick(): void {
    console.info('自定义模式被点击');
    // 跳转到自定义模式页面
    router.pushUrl({
      url: 'pages/CustomMode',
      params: {
        mode: 'custom'
      }
    }).then(() => {
      console.info('跳转到自定义模式页面成功');
    }).catch((err: Error) => {
      console.error('跳转失败:', err);
      promptAction.showToast({
        message: '页面跳转失败，请重试',
        duration: 2000
      });
    });
  }

  build() {
    Column() {
      // 顶部装饰元素
      Row() {
        Circle({ width: 60, height: 60 })
          .fill('#007DFF')
          .opacity(0.1)
          .margin({ right: 20 })
        Circle({ width: 40, height: 40 })
          .fill('#007DFF')
          .opacity(0.15)
      }
      .width('100%')
      .justifyContent(FlexAlign.Start)
      .padding({ left: 30, top: 40 })

      // 大标题：技能选择模拟器
      Text('技能选择模拟器')
        .fontSize(42)
        .fontWeight(FontWeight.Bold)
        .fontColor('#1A1A1A')
        .margin({ top: 40, bottom: 80 })
        .textAlign(TextAlign.Center)
        .width('100%')
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(1)

      // 副标题
      Text('请选择您想要体验的技能模式')
        .fontSize(18)
        .fontColor('#666666')
        .margin({ bottom: 60 })
        .textAlign(TextAlign.Center)
        .width('100%')

      // 按钮容器
      Column() {
        // 五子棋模式按钮
        Button('五子棋模式', { type: ButtonType.Capsule })
          .width(280)
          .height(60)
          .fontSize(22)
          .fontWeight(FontWeight.Medium)
          .backgroundColor('#007DFF')
          .fontColor(Color.White)
          .margin({ bottom: 30 })
          .borderRadius(30)
          .shadow({
            radius: 8,
            color: '#007DFF33',
            offsetX: 0,
            offsetY: 4
          })
          .stateEffect(true)
          .onClick(() => this.handleGomokuClick())

        // 台球模式按钮
        Button('台球模式', { type: ButtonType.Capsule })
          .width(280)
          .height(60)
          .fontSize(22)
          .fontWeight(FontWeight.Medium)
          .backgroundColor('#007DFF')
          .fontColor(Color.White)
          .margin({ bottom: 30 })
          .borderRadius(30)
          .shadow({
            radius: 8,
            color: '#007DFF33',
            offsetX: 0,
            offsetY: 4
          })
          .stateEffect(true)
          .onClick(() => this.handleBilliardsClick())

        // 自定义模式按钮
        Button('自定义', { type: ButtonType.Capsule })
          .width(280)
          .height(60)
          .fontSize(22)
          .fontWeight(FontWeight.Medium)
          .backgroundColor('#007DFF')
          .fontColor(Color.White)
          .borderRadius(30)
          .shadow({
            radius: 8,
            color: '#007DFF33',
            offsetX: 0,
            offsetY: 4
          })
          .stateEffect(true)
          .onClick(() => this.handleCustomClick())
      }
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .width('100%')

      // 底部装饰元素
      Row() {
        Circle({ width: 40, height: 40 })
          .fill('#007DFF')
          .opacity(0.15)
          .margin({ right: 20 })
        Circle({ width: 60, height: 60 })
          .fill('#007DFF')
          .opacity(0.1)
      }
      .width('100%')
      .justifyContent(FlexAlign.End)
      .padding({ right: 30, top: 80 })

      // 备案信息
      Text('备案/许可证编号为：粤ICP备2026052266号，审核通过日期：2026-05-06。')
        .fontSize(10)
        .fontColor('#999999')
        .margin({ top: 40 })
        .textAlign(TextAlign.Center)
        .width('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
    .padding({ left: 24, right: 24 })
  }
}