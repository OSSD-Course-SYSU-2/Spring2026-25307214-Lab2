import promptAction from '@ohos.promptAction';
import router from '@ohos.router';

@Entry
@Component
struct BilliardsMode {

  // 开始分配按钮点击事件
  handleStartAllocation(): void {
    console.info('开始分配按钮被点击');
    
    // 跳转到台球技能分配页面
    router.pushUrl({
      url: 'pages/BilliardsSkillAllocation',
      params: {
        mode: 'billiards'
      }
    }).then(() => {
      console.info('跳转到台球技能分配页面成功');
    }).catch((err: Error) => {
      console.error('跳转失败:', err);
      promptAction.showToast({
        message: '页面跳转失败，请重试',
        duration: 2000
      });
    });
  }

  // 返回首页
  handleBack(): void {
    console.info('返回首页');
    router.back();
  }

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        // 返回按钮
        Row() {
          Text('‹')
            .fontSize(24)
            .fontColor('#007DFF')
            .margin({ right: 4 })
          Text('返回')
            .fontSize(16)
            .fontColor('#007DFF')
        }
        .padding({ left: 16, top: 12, bottom: 12, right: 20 })
        .borderRadius(20)
        .backgroundColor('#F0F7FF')
        .onClick(() => this.handleBack())

        Blank()

        // 页面标题
        Text('台球模式')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#1A1A1A')

        Blank()

        // 占位元素，保持对称
        Row() {
          Text('')
        }
        .width(80)
      }
      .width('100%')
      .height(60)
      .padding({ left: 16, right: 16 })
      .alignItems(VerticalAlign.Center)
      .justifyContent(FlexAlign.SpaceBetween)

      Divider()
        .strokeWidth(1)
        .color('#E6E6E6')
        .margin({ top: 8, bottom: 32 })

      // 主要内容区域
      Scroll() {
        Column() {
          // 模式介绍卡片
          Column() {
            Text('台球技能模式')
              .fontSize(28)
              .fontWeight(FontWeight.Bold)
              .fontColor('#1A1A1A')
              .margin({ bottom: 16 })
              .textAlign(TextAlign.Center)
              .width('100%')

            Text('体验独特的台球技能对战')
              .fontSize(18)
              .fontColor('#666666')
              .margin({ bottom: 32 })
              .textAlign(TextAlign.Center)
              .width('100%')

            // 技能分配说明
            Column() {
              Text('技能分配规则')
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#1A1A1A')
                .margin({ bottom: 16 })
                .textAlign(TextAlign.Center)
                .width('100%')

              Column() {
                Row() {
                  Circle({ width: 8, height: 8 })
                    .fill('#007DFF')
                    .margin({ right: 12 })
                  Text('系统将从16个台球技能中随机选择10个')
                    .fontSize(16)
                    .fontColor('#666666')
                    .flexGrow(1)
                }
                .margin({ bottom: 12 })

                Row() {
                  Circle({ width: 8, height: 8 })
                    .fill('#007DFF')
                    .margin({ right: 12 })
                  Text('平均分配给两方玩家（每方5个技能）')
                    .fontSize(16)
                    .fontColor('#666666')
                    .flexGrow(1)
                }
                .margin({ bottom: 12 })

                Row() {
                  Circle({ width: 8, height: 8 })
                    .fill('#007DFF')
                    .margin({ right: 12 })
                  Text('技能类型包括：主动、被动、大招、特殊')
                    .fontSize(16)
                    .fontColor('#666666')
                    .flexGrow(1)
                }
              }
              .padding({ left: 20, right: 20 })
              .margin({ bottom: 32 })
            }
            .padding({ top: 24, bottom: 24, left: 24, right: 24 })
            .backgroundColor('#FFFFFF')
            .borderRadius(16)
            .shadow({
              radius: 8,
              color: '#0000000D',
              offsetX: 0,
              offsetY: 2
            })
            .margin({ bottom: 32 })

            // 技能统计
            Row() {
              Column() {
                Text('16')
                  .fontSize(28)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#007DFF')
                  .margin({ bottom: 4 })
                Text('总技能数')
                  .fontSize(14)
                  .fontColor('#666666')
              }
              .width('33%')
              .alignItems(HorizontalAlign.Center)

              Column() {
                Text('10')
                  .fontSize(28)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#FF6B35')
                  .margin({ bottom: 4 })
                Text('分配数量')
                  .fontSize(14)
                  .fontColor('#666666')
              }
              .width('33%')
              .alignItems(HorizontalAlign.Center)

              Column() {
                Text('5')
                  .fontSize(28)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#34C759')
                  .margin({ bottom: 4 })
                Text('每方获得')
                  .fontSize(14)
                  .fontColor('#666666')
              }
              .width('33%')
              .alignItems(HorizontalAlign.Center)
            }
            .width('100%')
            .padding({ top: 20, bottom: 20 })
            .backgroundColor('#F8F9FA')
            .borderRadius(12)
            .margin({ bottom: 40 })

            // 开始分配按钮
            Button('开始分配技能', { type: ButtonType.Capsule })
              .width(280)
              .height(56)
              .fontSize(20)
              .fontWeight(FontWeight.Medium)
              .backgroundColor('#007DFF')
              .fontColor(Color.White)
              .borderRadius(28)
              .shadow({
                radius: 12,
                color: '#007DFF33',
                offsetX: 0,
                offsetY: 6
              })
              .stateEffect(true)
              .onClick(() => this.handleStartAllocation())

            // 提示文字
            Text('接下来系统会自动帮你分配技能')
              .fontSize(16)
              .fontColor('#999999')
              .margin({ top: 24 })
              .textAlign(TextAlign.Center)
              .width('100%')
          }
          .padding({ left: 24, right: 24 })
        }
        .width('100%')
        .padding({ top: 16, bottom: 20 })

        // 备案信息
        Text('备案/许可证编号为：粤ICP备2026052266号，审核通过日期：2026-05-06。')
          .fontSize(10)
          .fontColor('#999999')
          .margin({ bottom: 20 })
          .textAlign(TextAlign.Center)
          .width('100%')
      }
      .scrollable(ScrollDirection.Vertical)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
    .padding({ top: 24 })
  }
}