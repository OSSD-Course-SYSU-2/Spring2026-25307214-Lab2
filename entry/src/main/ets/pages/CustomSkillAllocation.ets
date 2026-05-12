import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

// 自定义技能接口
interface CustomSkill {
  id: number;
  name: string;
  description: string;
  type: 'active' | 'passive' | 'ultimate' | 'special';
}

// 玩家技能接口
interface PlayerSkills {
  playerName: string;
  skills: CustomSkill[];
}

// 分配结果接口
interface SkillAllocationResult {
  player1: PlayerSkills;
  player2: PlayerSkills;
  allocationTime: string;
}

@Entry
@Component
struct CustomSkillAllocation {
  // 分配结果
  @State allocationResult: SkillAllocationResult = {
    player1: { playerName: '玩家1', skills: [] },
    player2: { playerName: '玩家2', skills: [] },
    allocationTime: ''
  };
  
  @State isAllocating: boolean = false;
  @State showResult: boolean = false;
  
  // 从路由参数获取的数据
  private customSkills: CustomSkill[] = [];
  private totalSkills: number = 0;
  private skillsPerPlayer: number = 0;

  aboutToAppear(): void {
    // 从路由参数获取数据
    const params = router.getParams() as Record<string, string>;
    this.totalSkills = parseInt(params['totalSkills'] || '0');
    this.skillsPerPlayer = parseInt(params['skillsPerPlayer'] || '0');
    
    try {
      const skillsJson = params['skills'] || '[]';
      this.customSkills = JSON.parse(skillsJson) as CustomSkill[];
      console.info(`接收到自定义技能: ${this.customSkills.length}个`);
      
      // 自动开始分配
      this.startAllocation();
    } catch (error) {
      console.error('解析技能数据失败:', error);
      promptAction.showToast({
        message: '数据解析失败，请返回重试',
        duration: 2000
      });
    }
  }

  // 随机选择技能
  selectRandomSkills(skills: CustomSkill[], count: number): CustomSkill[] {
    if (skills.length <= count) {
      return skills.slice().sort(() => Math.random() - 0.5);
    }
    
    // 随机选择指定数量的技能
    const shuffled = skills.slice().sort(() => Math.random() - 0.5);
    return shuffled.slice(0, count);
  }

  // 分配技能给两方玩家
  allocateSkillsToPlayers(): SkillAllocationResult {
    // 从自定义技能中随机选择指定数量的技能
    const totalToAllocate = this.skillsPerPlayer * 2;
    const selectedSkills = this.selectRandomSkills(this.customSkills, totalToAllocate);
    
    // 打乱顺序
    const shuffledSkills = selectedSkills.slice().sort(() => Math.random() - 0.5);
    
    // 平均分配给两方
    const player1Skills = shuffledSkills.slice(0, this.skillsPerPlayer);
    const player2Skills = shuffledSkills.slice(this.skillsPerPlayer, totalToAllocate);
    
    return {
      player1: {
        playerName: '玩家1',
        skills: player1Skills
      },
      player2: {
        playerName: '玩家2',
        skills: player2Skills
      },
      allocationTime: new Date().toLocaleString()
    };
  }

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
      this.allocationResult = this.allocateSkillsToPlayers();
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

  // 返回技能输入页面
  handleBack(): void {
    router.back();
  }

  // 获取技能类型文本
  getSkillTypeText(type: string): string {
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
      case 'ultimate': return '#FF9500';
      case 'special': return '#AF52DE';
      default: return '#8E8E93';
    }
  }

  // 获取技能类型背景色
  getSkillTypeBgColor(type: string): ResourceColor {
    switch (type) {
      case 'active': return '#F0F7FF';
      case 'passive': return '#F0FFF4';
      case 'ultimate': return '#FFF8F0';
      case 'special': return '#F9F0FF';
      default: return '#F5F5F5';
    }
  }

  // 渲染技能卡片
  @Builder
  SkillCard(skill: CustomSkill, index: number) {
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
        .textAlign(TextAlign.Start)
        .width('100%')
    }
    .padding({ top: 16, bottom: 16, left: 20, right: 20 })
    .backgroundColor(Color.White)
    .borderRadius(12)
    .border({
      width: 1,
      color: '#E5E5E5',
      radius: 12
    })
    .margin({ bottom: 12 })
    .shadow({
      radius: 4,
      color: '#0000000D',
      offsetX: 0,
      offsetY: 2
    })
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

        // 标题
        Text('自定义技能分配结果')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#1A1A1A')
          .margin({ left: 20 })
          .flexGrow(1)
      }
      .width('100%')
      .padding({ top: 12, bottom: 20 })
      .backgroundColor(Color.White)
      .shadow({
        radius: 4,
        color: '#0000000D',
        offsetX: 0,
        offsetY: 2
      })

      // 主要内容区域
      Scroll() {
        Column() {
          // 分配说明
          Column() {
            Text('自定义技能分配结果')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor('#1A1A1A')
              .margin({ bottom: 12 })
            
            Text(`系统已从 ${this.totalSkills} 个自定义技能中随机选择 ${this.skillsPerPlayer * 2} 个技能，平均分配给双方玩家。`)
              .fontSize(16)
              .fontColor('#666666')
              .margin({ bottom: 8 })
            
            Row() {
              Circle({ width: 8, height: 8 })
                .fill('#007DFF')
                .margin({ right: 12 })
              Column() {
                Text(`总技能数: ${this.totalSkills}`)
                  .fontSize(14)
                  .fontColor('#666666')
                  .margin({ bottom: 2 })
                Text(`每人分配: ${this.skillsPerPlayer} 个技能`)
                  .fontSize(14)
                  .fontColor('#666666')
              }
            }
            .width('100%')
            .margin({ bottom: 16 })
            
            // 分配状态
            if (this.isAllocating) {
              Row() {
                LoadingProgress()
                  .width(24)
                  .height(24)
                  .color('#007DFF')
                Text('正在分配技能...')
                  .fontSize(16)
                  .fontColor('#007DFF')
                  .margin({ left: 12 })
              }
              .justifyContent(FlexAlign.Center)
              .width('100%')
              .padding({ top: 20, bottom: 20 })
            }
          }
          .padding({ top: 24, bottom: 24, left: 20, right: 20 })
          .backgroundColor('#F8F9FA')
          .borderRadius(16)
          .margin({ top: 20, left: 16, right: 16, bottom: 32 })

          // 分配结果
          if (this.showResult && !this.isAllocating) {
            Column() {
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

                ForEach(this.allocationResult.player1.skills, (skill: CustomSkill, index: number) => {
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

                ForEach(this.allocationResult.player2.skills, (skill: CustomSkill, index: number) => {
                  this.SkillCard(skill, index)
                })
              }
              .padding({ top: 20, bottom: 20, left: 20, right: 20 })
              .backgroundColor('#F8F9FA')
              .borderRadius(16)
              .margin({ bottom: 24 })

              // 重新分配按钮
              Button('重新分配', { type: ButtonType.Capsule })
                .width(200)
                .height(48)
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .backgroundColor('#FF9500')
                .fontColor(Color.White)
                .borderRadius(24)
                .shadow({
                  radius: 8,
                  color: '#FF950033',
                  offsetX: 0,
                  offsetY: 4
                })
                .stateEffect(true)
                .onClick(() => this.reallocate())
                .margin({ bottom: 32 })

              // 分配时间
              Text(`分配时间: ${this.allocationResult.allocationTime}`)
                .fontSize(14)
                .fontColor('#999999')
                .margin({ bottom: 32 })
                .textAlign(TextAlign.Center)
                .width('100%')
            }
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