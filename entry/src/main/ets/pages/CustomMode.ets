import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

@Entry
@Component
struct CustomMode {
  // 总技能数
  @State totalSkills: number = 10;
  // 每人分配技能数
  @State skillsPerPlayer: number = 5;
  // 是否显示输入表单
  @State showForm: boolean = true;

  // 处理总技能数输入
  handleTotalSkillsChange(value: string): void {
    const num = parseInt(value);
    if (!isNaN(num) && num >= 2 && num <= 50) {
      this.totalSkills = num;
      // 自动调整每人分配技能数（不超过总技能数的一半）
      const maxPerPlayer = Math.floor(num / 2);
      if (this.skillsPerPlayer > maxPerPlayer) {
        this.skillsPerPlayer = maxPerPlayer;
      }
    }
  }

  // 处理每人分配技能数输入
  handleSkillsPerPlayerChange(value: string): void {
    const num = parseInt(value);
    if (!isNaN(num) && num >= 1 && num <= Math.floor(this.totalSkills / 2)) {
      this.skillsPerPlayer = num;
    }
  }

  // 验证输入
  validateInput(): boolean {
    if (this.totalSkills < 2) {
      promptAction.showToast({
        message: '总技能数不能少于2个',
        duration: 2000
      });
      return false;
    }
    
    if (this.skillsPerPlayer < 1) {
      promptAction.showToast({
        message: '每人分配技能数不能少于1个',
        duration: 2000
      });
      return false;
    }
    
    if (this.skillsPerPlayer * 2 > this.totalSkills) {
      promptAction.showToast({
        message: '每人分配技能数不能超过总技能数的一半',
        duration: 2000
      });
      return false;
    }
    
    return true;
  }

  // 开始自定义技能输入
  handleStartCustom(): void {
    if (!this.validateInput()) {
      return;
    }
    
    console.info(`开始自定义: 总技能数=${this.totalSkills}, 每人分配=${this.skillsPerPlayer}`);
    
    // 跳转到技能输入页面
    router.pushUrl({
      url: 'pages/CustomSkillInput',
      params: {
        totalSkills: this.totalSkills.toString(),
        skillsPerPlayer: this.skillsPerPlayer.toString()
      }
    }).then(() => {
      console.info('跳转到技能输入页面成功');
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

        // 标题
        Text('自定义模式')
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
          // 说明卡片
          Column() {
            Text('自定义技能分配')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor('#1A1A1A')
              .margin({ bottom: 12 })
            
            Text('在此模式下，您可以完全自定义技能和分配规则：')
              .fontSize(16)
              .fontColor('#666666')
              .margin({ bottom: 8 })
            
            Row() {
              Circle({ width: 6, height: 6 })
                .fill('#007DFF')
                .margin({ right: 8, top: 6 })
              Text('设置总技能数（2-50个）')
                .fontSize(14)
                .fontColor('#666666')
                .flexGrow(1)
            }
            .width('100%')
            .margin({ bottom: 4 })
            
            Row() {
              Circle({ width: 6, height: 6 })
                .fill('#007DFF')
                .margin({ right: 8, top: 6 })
              Text('为每个技能输入名称和描述')
                .fontSize(14)
                .fontColor('#666666')
                .flexGrow(1)
            }
            .width('100%')
            .margin({ bottom: 4 })
            
            Row() {
              Circle({ width: 6, height: 6 })
                .fill('#007DFF')
                .margin({ right: 8, top: 6 })
              Text('设置每人分配的技能数')
                .fontSize(14)
                .fontColor('#666666')
                .flexGrow(1)
            }
            .width('100%')
            .margin({ bottom: 4 })
            
            Row() {
              Circle({ width: 6, height: 6 })
                .fill('#007DFF')
                .margin({ right: 8, top: 6 })
              Text('系统将随机分配技能给双方玩家')
                .fontSize(14)
                .fontColor('#666666')
                .flexGrow(1)
            }
            .width('100%')
          }
          .padding({ top: 24, bottom: 24, left: 20, right: 20 })
          .backgroundColor('#F8F9FA')
          .borderRadius(16)
          .margin({ top: 20, left: 16, right: 16, bottom: 32 })

          // 输入表单
          if (this.showForm) {
            Column() {
              // 总技能数输入
              Column() {
                Row() {
                  Text('总技能数')
                    .fontSize(16)
                    .fontWeight(FontWeight.Medium)
                    .fontColor('#1A1A1A')
                    .flexGrow(1)
                  
                  Text(`${this.totalSkills}`)
                    .fontSize(16)
                    .fontColor('#007DFF')
                    .fontWeight(FontWeight.Bold)
                }
                .margin({ bottom: 8 })
                
                Text('请输入总技能数量（2-50）')
                  .fontSize(14)
                  .fontColor('#999999')
                  .margin({ bottom: 12 })
                
                TextInput({
                  placeholder: '例如：10',
                  text: this.totalSkills.toString()
                })
                .width('100%')
                .height(48)
                .backgroundColor(Color.White)
                .border({
                  width: 1,
                  color: '#E5E5E5',
                  radius: 8
                })
                .padding({ left: 16, right: 16 })
                .fontSize(16)
                .fontColor('#1A1A1A')
                .onChange((value: string) => this.handleTotalSkillsChange(value))
                .margin({ bottom: 24 })
              }

              // 每人分配技能数输入
              Column() {
                Row() {
                  Text('每人分配技能数')
                    .fontSize(16)
                    .fontWeight(FontWeight.Medium)
                    .fontColor('#1A1A1A')
                    .flexGrow(1)
                  
                  Text(`${this.skillsPerPlayer}`)
                    .fontSize(16)
                    .fontColor('#007DFF')
                    .fontWeight(FontWeight.Bold)
                }
                .margin({ bottom: 8 })
                
                Text(`每人将分配到 ${this.skillsPerPlayer} 个技能，共 ${this.skillsPerPlayer * 2} 个技能将被分配`)
                  .fontSize(14)
                  .fontColor('#999999')
                  .margin({ bottom: 12 })
                
                TextInput({
                  placeholder: `最大 ${Math.floor(this.totalSkills / 2)}`,
                  text: this.skillsPerPlayer.toString()
                })
                .width('100%')
                .height(48)
                .backgroundColor(Color.White)
                .border({
                  width: 1,
                  color: '#E5E5E5',
                  radius: 8
                })
                .padding({ left: 16, right: 16 })
                .fontSize(16)
                .fontColor('#1A1A1A')
                .onChange((value: string) => this.handleSkillsPerPlayerChange(value))
                .margin({ bottom: 32 })
              }

              // 开始按钮
              Button('开始输入技能', { type: ButtonType.Capsule })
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
                .onClick(() => this.handleStartCustom())
                .margin({ bottom: 40 })
            }
            .padding({ left: 24, right: 24 })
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