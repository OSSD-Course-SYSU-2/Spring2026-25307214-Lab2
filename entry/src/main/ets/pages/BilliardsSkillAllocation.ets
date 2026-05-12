import promptAction from '@ohos.promptAction';
import router from '@ohos.router';
import { BilliardsSkill, allocateBilliardsSkillsToPlayers, PlayerSkills, SkillAllocationResult } from '../model/BilliardsSkill';

@Entry
@Component
struct BilliardsSkillAllocation {
  @State allocationResult: SkillAllocationResult = allocateBilliardsSkillsToPlayers();
  @State isAllocating: boolean = false;
  @State showResult: boolean = false;

  // 开始分配技能
  startAllocation(): void {
    if (this.isAllocating) {
      return;
    }

    this.isAllocating = true;
    this.showResult = false;

    promptAction.showToast({
      message: '系统正在分配技能...',
      duration: 1500
    });
    
    // 模拟分配过程
    setTimeout((): void => {
      this.allocationResult = allocateBilliardsSkillsToPlayers();
      this.isAllocating = false;
      this.showResult = true;
      
      promptAction.showToast({
        message: '系统已完成技能分配！',
        duration: 2000
      });
    }, 2000);
  }

  // 重新分配
  reallocate(): void {
    this.startAllocation();
  }

  // 返回上一页
  handleBack(): void {
    router.back();
  }



  // 渲染技能卡片
  @Builder
  SkillCard(skill: BilliardsSkill, index: number) {
    Column() {
      // 技能序号和名称
      Row() {
        Text(`${index + 1}. ${skill.name}`)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#1A1A1A')
          .flexGrow(1)
        
        // 技能类型标签
        Text(this.getSkillTypeText(skill.type))
          .fontSize(12)
          .fontColor(this.getSkillTypeColor(skill.type))
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .backgroundColor(this.getSkillTypeBgColor(skill.type))
          .borderRadius(10)
      }
      .width('100%')
      .margin({ bottom: 8 })

      // 技能描述
      Text(skill.description)
        .fontSize(14)
        .fontColor('#666666')
        .lineHeight(20)
        .margin({ bottom: 12 })

      // 技能属性
      Row() {
        if (skill.cooldown) {
          Row() {
            Text('冷却:')
              .fontSize(12)
              .fontColor('#999999')
              .margin({ right: 4 })
            Text(`${skill.cooldown}回合`)
              .fontSize(12)
              .fontWeight(FontWeight.Medium)
              .fontColor('#007DFF')
          }
          .margin({ right: 16 })
        }

        if (skill.cost) {
          Row() {
            Text('消耗:')
              .fontSize(12)
              .fontColor('#999999')
              .margin({ right: 4 })
            Text(`${skill.cost}能量`)
              .fontSize(12)
              .fontWeight(FontWeight.Medium)
              .fontColor('#FF6B35')
          }
          .margin({ right: 16 })
        }

        if (skill.usageLimit) {
          Row() {
            Text('使用:')
              .fontSize(12)
              .fontColor('#999999')
              .margin({ right: 4 })
            Text(`${skill.usageLimit}次`)
              .fontSize(12)
              .fontWeight(FontWeight.Medium)
              .fontColor('#34C759')
          }
        }
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .width('100%')
    .padding({ top: 16, bottom: 16, left: 20, right: 20 })
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .shadow({
      radius: 4,
      color: '#0000000D',
      offsetX: 0,
      offsetY: 2
    })
    .margin({ bottom: 12 })
  }

  // 获取技能类型文本
  getSkillTypeText(type: string): string {
    switch (type) {
      case 'active': return '主动';
      case 'passive': return '被动';
      case 'ultimate': return '大招';
      case 'special': return '特殊';
      default: return type;
    }
  }

  // 获取技能类型颜色
  getSkillTypeColor(type: string): ResourceColor {
    switch (type) {
      case 'active': return '#007DFF';
      case 'passive': return '#34C759';
      case 'ultimate': return '#FF6B35';
      case 'special': return '#AF52DE';
      default: return '#666666';
    }
  }

  // 获取技能类型背景色
  getSkillTypeBgColor(type: string): ResourceColor {
    switch (type) {
      case 'active': return '#E6F2FF';
      case 'passive': return '#E6F7EB';
      case 'ultimate': return '#FFEDE6';
      case 'special': return '#F5E6FF';
      default: return '#F5F5F5';
    }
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
        Text('台球技能分配')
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
        .margin({ top: 8, bottom: 24 })

      Scroll() {
        Column() {
          // 分配说明卡片
          Column() {
            Text('技能分配说明')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#1A1A1A')
              .margin({ bottom: 16 })
              .textAlign(TextAlign.Center)
              .width('100%')

            Text('系统将从16个技能中随机选择10个')
              .fontSize(16)
              .fontColor('#666666')
              .margin({ bottom: 8 })
              .textAlign(TextAlign.Center)

            Text('平均分配给两方玩家（每方5个技能）')
              .fontSize(16)
              .fontColor('#666666')
              .margin({ bottom: 16 })
              .textAlign(TextAlign.Center)

            // 技能统计
            Row() {
              Column() {
                Text('16')
                  .fontSize(24)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#007DFF')
                  .margin({ bottom: 4 })
                Text('总技能数')
                  .fontSize(12)
                  .fontColor('#666666')
              }
              .width('33%')
              .alignItems(HorizontalAlign.Center)

              Column() {
                Text('10')
                  .fontSize(24)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#FF6B35')
                  .margin({ bottom: 4 })
                Text('分配数量')
                  .fontSize(12)
                  .fontColor('#666666')
              }
              .width('33%')
              .alignItems(HorizontalAlign.Center)

              Column() {
                Text('5')
                  .fontSize(24)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#34C759')
                  .margin({ bottom: 4 })
                Text('每方获得')
                  .fontSize(12)
                  .fontColor('#666666')
              }
              .width('33%')
              .alignItems(HorizontalAlign.Center)
            }
            .width('100%')
            .padding({ top: 16, bottom: 16 })
            .backgroundColor('#F8F9FA')
            .borderRadius(12)
            .margin({ bottom: 24 })

            // 分配按钮
            Button(this.isAllocating ? '分配中...' : '开始分配', { type: ButtonType.Capsule })
              .width(240)
              .height(48)
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
              .backgroundColor(this.isAllocating ? '#CCCCCC' : '#007DFF')
              .fontColor(Color.White)
              .borderRadius(24)
              .shadow({
                radius: 8,
                color: '#007DFF33',
                offsetX: 0,
                offsetY: 4
              })
              .stateEffect(!this.isAllocating)
              .enabled(!this.isAllocating)
              .onClick(() => this.startAllocation())
              .margin({ bottom: 8 })

            // 重新分配按钮
            if (this.showResult) {
              Button('重新分配', { type: ButtonType.Capsule })
                .width(240)
                .height(48)
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .backgroundColor('#FF6B35')
                .fontColor(Color.White)
                .borderRadius(24)
                .shadow({
                  radius: 8,
                  color: '#FF6B3533',
                  offsetX: 0,
                  offsetY: 4
                })
                .stateEffect(true)
                .onClick(() => this.reallocate())
                .margin({ bottom: 24 })
            }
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

          // 分配结果
          if (this.showResult) {
            Column() {
              Text('分配结果')
                .fontSize(22)
                .fontWeight(FontWeight.Bold)
                .fontColor('#1A1A1A')
                .margin({ bottom: 24 })
                .textAlign(TextAlign.Center)
                .width('100%')

              // 玩家1技能
              Column() {
                Row() {
                  Circle({ width: 12, height: 12 })
                    .fill('#007DFF')
                    .margin({ right: 8 })
                  Text(`${this.allocationResult.player1.playerName}的技能`)
                    .fontSize(18)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#1A1A1A')
                }
                .margin({ bottom: 16 })

                ForEach(this.allocationResult.player1.skills, (skill: BilliardsSkill, index: number) => {
                  this.SkillCard(skill, index)
                })
              }
              .padding({ top: 20, bottom: 20, left: 20, right: 20 })
              .backgroundColor('#F8F9FA')
              .borderRadius(16)
              .margin({ bottom: 24 })

              // 玩家2技能
              Column() {
                Row() {
                  Circle({ width: 12, height: 12 })
                    .fill('#FF6B35')
                    .margin({ right: 8 })
                  Text(`${this.allocationResult.player2.playerName}的技能`)
                    .fontSize(18)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#1A1A1A')
                }
                .margin({ bottom: 16 })

                ForEach(this.allocationResult.player2.skills, (skill: BilliardsSkill, index: number) => {
                  this.SkillCard(skill, index)
                })
              }
              .padding({ top: 20, bottom: 20, left: 20, right: 20 })
              .backgroundColor('#F8F9FA')
              .borderRadius(16)
              .margin({ bottom: 24 })

            }
          }

          // 分配时间
          if (this.showResult) {
            Text(`分配时间: ${this.allocationResult.allocationTime}`)
              .fontSize(14)
              .fontColor('#999999')
              .margin({ bottom: 32 })
              .textAlign(TextAlign.Center)
              .width('100%')
          }
        }
        .padding({ left: 16, right: 16, bottom: 20 })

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