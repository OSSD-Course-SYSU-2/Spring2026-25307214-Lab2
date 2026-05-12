import router from '@ohos.router';
import promptAction from '@ohos.promptAction';
import { GomokuSkill, allocateSkillsToPlayers, PlayerSkills, SkillAllocationResult } from '../model/GomokuSkill';

@Entry
@Component
struct GomokuSkillAllocation {
  @State allocationResult: SkillAllocationResult = allocateSkillsToPlayers();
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
      this.allocationResult = allocateSkillsToPlayers();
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

  // 返回五子棋模式页面
  handleBack(): void {
    router.back();
  }

  // 渲染单个技能卡片
  @Builder
  SkillCard(skill: GomokuSkill) {
    Column() {
      // 技能名称和类型标签
      Row() {
        Text(skill.name)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#1A1A1A')
          .layoutWeight(1)
        
        // 技能类型标签
        Text(this.getSkillTypeLabel(skill.type))
          .fontSize(12)
          .fontColor(this.getSkillTypeColor(skill.type))
          .backgroundColor(this.getSkillTypeBgColor(skill.type))
          .padding({ left: 6, right: 6, top: 2, bottom: 2 })
          .borderRadius(10)
      }
      .width('100%')
      .margin({ bottom: 8 })

      // 技能描述
      Text(skill.description)
        .fontSize(13)
        .fontColor('#666666')
        .textAlign(TextAlign.Start)
        .width('100%')
        .margin({ bottom: 8 })
        .maxLines(3)
        .textOverflow({ overflow: TextOverflow.Ellipsis })

      // 技能属性
      Row() {
        if (skill.cooldown) {
          Row() {
            Text('🔄')
              .fontSize(12)
              .margin({ right: 4 })
            Text(`CD: ${skill.cooldown}回合`)
              .fontSize(12)
              .fontColor('#666666')
          }
          .margin({ right: 12 })
        }
        
        if (skill.cost !== undefined) {
          Row() {
            Text('⚡')
              .fontSize(12)
              .margin({ right: 4 })
            Text(`消耗: ${skill.cost}能量`)
              .fontSize(12)
              .fontColor('#666666')
          }
          .margin({ right: 12 })
        }
        
        if (skill.usageLimit) {
          Row() {
            Text('🎯')
              .fontSize(12)
              .margin({ right: 4 })
            Text(`每局${skill.usageLimit}次`)
              .fontSize(12)
              .fontColor('#666666')
          }
        }
      }
      .width('100%')
      .margin({ bottom: 4 })
    }
    .width('100%')
    .padding(12)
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

  // 获取技能类型标签
  getSkillTypeLabel(type: string): string {
    switch (type) {
      case 'active': return '主动';
      case 'passive': return '被动';
      case 'ultimate': return '大招';
      case 'special': return '特殊';
      default: return '未知';
    }
  }

  // 获取技能类型颜色
  getSkillTypeColor(type: string): ResourceColor {
    switch (type) {
      case 'active': return '#007DFF';
      case 'passive': return '#34C759';
      case 'ultimate': return '#FF3B30';
      case 'special': return '#AF52DE';
      default: return '#8E8E93';
    }
  }

  // 获取技能类型背景色
  getSkillTypeBgColor(type: string): ResourceColor {
    switch (type) {
      case 'active': return '#E6F2FF';
      case 'passive': return '#E6F7E9';
      case 'ultimate': return '#FFE6E6';
      case 'special': return '#F2E6FF';
      default: return '#F2F2F7';
    }
  }

  // 渲染玩家技能区域
  @Builder
  PlayerSkillsSection(player: PlayerSkills, playerColor: ResourceColor) {
    Column() {
      // 玩家标题
      Row() {
        Circle({ width: 12, height: 12 })
          .fill(playerColor)
          .margin({ right: 8 })
        
        Text(player.playerName)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#1A1A1A')
        
        Text(`(${player.skills.length}个技能)`)
          .fontSize(14)
          .fontColor('#666666')
          .margin({ left: 8 })
      }
      .width('100%')
      .justifyContent(FlexAlign.Start)
      .margin({ bottom: 16 })

      // 技能列表
      Column() {
        ForEach(player.skills, (skill: GomokuSkill) => {
          this.SkillCard(skill)
        })
      }
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 20, bottom: 20 })
    .backgroundColor('#F8F9FA')
    .borderRadius(16)
    .margin({ bottom: 24 })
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
        
        Text('技能分配结果')
          .fontSize(20)
          .fontWeight(FontWeight.Medium)
          .fontColor('#1A1A1A')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
      }
      .width('100%')
      .height(60)
      .backgroundColor('#FFFFFF')
      .padding({ left: 16, right: 16 })
      .shadow({
        radius: 4,
        color: '#0000000D',
        offsetX: 0,
        offsetY: 2
      })

      Scroll() {
        Column() {
          if (!this.showResult) {
            // 分配前的提示
            Column() {
              // 五子棋图标
              Column() {
                Column() {
                  ForEach(Array.from({ length: 3 }), (_: string, rowIndex: number) => {
                    Row() {
                      ForEach(Array.from({ length: 3 }), (_: string, colIndex: number) => {
                        Column() {
                          Circle({ width: 6, height: 6 })
                            .fill('#666666')
                          
                          if (rowIndex === 1 && colIndex === 1) {
                            Circle({ width: 20, height: 20 })
                              .fill('#000000')
                              .margin({ top: -13 })
                          }
                        }
                        .width(40)
                        .height(40)
                        .justifyContent(FlexAlign.Center)
                        .alignItems(HorizontalAlign.Center)
                      })
                    }
                  })
                }
                .width(120)
                .height(120)
                .backgroundColor('#F5E6C8')
                .border({ width: 1, color: '#8B7355' })
                .borderRadius(8)
              }
              .margin({ bottom: 32 })

              Text('五子棋技能分配')
                .fontSize(24)
                .fontWeight(FontWeight.Bold)
                .fontColor('#1A1A1A')
                .margin({ bottom: 16 })
                .textAlign(TextAlign.Center)

              Text('系统将从53个技能中随机选择20个')
                .fontSize(16)
                .fontColor('#666666')
                .margin({ bottom: 8 })
                .textAlign(TextAlign.Center)

              Text('平均分配给两方玩家（每方10个技能）')
                .fontSize(16)
                .fontColor('#666666')
                .margin({ bottom: 48 })
                .textAlign(TextAlign.Center)

              // 开始分配按钮
              Button(this.isAllocating ? '分配中...' : '开始分配', { type: ButtonType.Capsule })
                .width(280)
                .height(56)
                .fontSize(20)
                .fontWeight(FontWeight.Medium)
                .backgroundColor(this.isAllocating ? '#999999' : '#007DFF')
                .fontColor(Color.White)
                .borderRadius(28)
                .shadow({
                  radius: 8,
                  color: this.isAllocating ? '#99999933' : '#007DFF33',
                  offsetX: 0,
                  offsetY: 4
                })
                .stateEffect(!this.isAllocating)
                .onClick(() => this.startAllocation())
                .opacity(this.isAllocating ? 0.8 : 1)
                .margin({ bottom: 32 })

              // 技能统计
              Column() {
                Text('技能统计')
                  .fontSize(18)
                  .fontWeight(FontWeight.Medium)
                  .fontColor('#1A1A1A')
                  .margin({ bottom: 16 })
                  .textAlign(TextAlign.Center)
                  .width('100%')

                Row() {
                  Column() {
                    Text('53')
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
                    Text('20')
                      .fontSize(24)
                      .fontWeight(FontWeight.Bold)
                      .fontColor('#FF9500')
                      .margin({ bottom: 4 })
                    Text('随机选择')
                      .fontSize(12)
                      .fontColor('#666666')
                  }
                  .width('33%')
                  .alignItems(HorizontalAlign.Center)

                  Column() {
                    Text('10')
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
              }
              .width('90%')
              .padding(20)
              .backgroundColor('#F8F9FA')
              .borderRadius(16)
              .shadow({
                radius: 8,
                color: '#00000008',
                offsetX: 0,
                offsetY: 4
              })
            }
            .width('100%')
            .padding({ top: 60, bottom: 40 })
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Center)
          } else {
            // 分配结果显示
            Column() {
              // 分配结果标题
              Row() {
                Text('🎲')
                  .fontSize(24)
                  .margin({ right: 8 })
                Text('技能分配完成')
                  .fontSize(22)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#1A1A1A')
              }
              .width('100%')
              .justifyContent(FlexAlign.Center)
              .margin({ bottom: 8 })

              Text(`分配时间: ${this.allocationResult.allocationTime}`)
                .fontSize(14)
                .fontColor('#666666')
                .margin({ bottom: 32 })
                .textAlign(TextAlign.Center)
                .width('100%')

              // 玩家1技能
              this.PlayerSkillsSection(this.allocationResult.player1, '#007DFF')

              // 玩家2技能
              this.PlayerSkillsSection(this.allocationResult.player2, '#FF3B30')

              // 重新分配按钮
              Button('重新分配', { type: ButtonType.Capsule })
                .width(200)
                .height(48)
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .backgroundColor('#34C759')
                .fontColor(Color.White)
                .borderRadius(24)
                .shadow({
                  radius: 6,
                  color: '#34C75933',
                  offsetX: 0,
                  offsetY: 3
                })
                .stateEffect(true)
                .onClick(() => this.reallocate())
                .margin({ top: 16, bottom: 40 })
            }
            .width('100%')
            .padding({ top: 20, bottom: 20 })
          }
        }
        .width('100%')
        .padding({ left: 16, right: 16 })

        // 备案信息
        Text('备案/许可证编号为：粤ICP备2026052266号，审核通过日期：2026-05-06。')
          .fontSize(10)
          .fontColor('#999999')
          .margin({ top: 20, bottom: 20 })
          .textAlign(TextAlign.Center)
          .width('100%')
      }
      .scrollable(ScrollDirection.Vertical)
      .scrollBar(BarState.Auto)
      .scrollBarColor('#007DFF')
      .scrollBarWidth(4)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}