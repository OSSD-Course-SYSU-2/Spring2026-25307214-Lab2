import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

// 自定义技能接口
interface CustomSkill {
  id: number;
  name: string;
  description: string;
  type: 'active' | 'passive' | 'ultimate' | 'special';
}

// 技能类型选项接口
interface SkillTypeOption {
  label: string;
  value: 'active' | 'passive' | 'ultimate' | 'special';
}

@Entry
@Component
struct CustomSkillInput {
  // 从路由参数获取数据
  private totalSkills: number = 10;
  private skillsPerPlayer: number = 5;
  
  // 技能列表
  @State skills: CustomSkill[] = [];
  // 当前编辑的技能索引
  @State currentSkillIndex: number = 0;
  // 技能名称的本地状态（用于减少重新渲染）
  @State skillNameInputs: string[] = [];
  // 技能描述的本地状态（用于减少重新渲染）
  @State skillDescInputs: string[] = [];
  // 技能类型选项
  private skillTypes: SkillTypeOption[] = [
    { label: '主动技能', value: 'active' },
    { label: '被动技能', value: 'passive' },
    { label: '大招技能', value: 'ultimate' },
    { label: '特殊技能', value: 'special' }
  ];

  aboutToAppear(): void {
    // 从路由参数获取数据
    const params = router.getParams() as Record<string, string>;
    this.totalSkills = parseInt(params['totalSkills'] || '10');
    this.skillsPerPlayer = parseInt(params['skillsPerPlayer'] || '5');
    
    // 初始化技能列表
    this.initializeSkills();
  }

  // 初始化技能列表
  initializeSkills(): void {
    const newSkills: CustomSkill[] = [];
    const newNames: string[] = [];
    const newDescs: string[] = [];
    
    for (let i = 0; i < this.totalSkills; i++) {
      newSkills.push({
        id: i + 1,
        name: '',
        description: '',
        type: 'active'
      });
      newNames.push('');
      newDescs.push('');
    }
    
    this.skills = newSkills;
    this.skillNameInputs = newNames;
    this.skillDescInputs = newDescs;
  }

  // 更新技能名称（实时更新本地状态）
  updateSkillNameLocal(index: number, name: string): void {
    const newNames = this.skillNameInputs.slice();
    newNames[index] = name;
    this.skillNameInputs = newNames;
  }

  // 更新技能名称（保存到全局状态）
  updateSkillNameGlobal(index: number): void {
    const name = this.skillNameInputs[index] || '';
    const newSkills = this.skills.slice();
    const oldSkill = newSkills[index];
    newSkills[index] = {
      id: oldSkill.id,
      name: name,
      description: oldSkill.description,
      type: oldSkill.type
    };
    this.skills = newSkills;
  }

  // 更新技能描述（实时更新本地状态）
  updateSkillDescriptionLocal(index: number, description: string): void {
    const newDescs = this.skillDescInputs.slice();
    newDescs[index] = description;
    this.skillDescInputs = newDescs;
  }

  // 更新技能描述（保存到全局状态）
  updateSkillDescriptionGlobal(index: number): void {
    const description = this.skillDescInputs[index] || '';
    const newSkills = this.skills.slice();
    const oldSkill = newSkills[index];
    newSkills[index] = {
      id: oldSkill.id,
      name: oldSkill.name,
      description: description,
      type: oldSkill.type
    };
    this.skills = newSkills;
  }

  // 更新技能类型
  updateSkillType(index: number, type: 'active' | 'passive' | 'ultimate' | 'special'): void {
    const newSkills = this.skills.slice(); // 复制数组
    const oldSkill = newSkills[index];
    newSkills[index] = {
      id: oldSkill.id,
      name: oldSkill.name,
      description: oldSkill.description,
      type: type
    };
    this.skills = newSkills;
  }

  // 验证所有技能是否已填写
  validateSkills(): boolean {
    // 首先将所有本地状态保存到全局状态
    for (let i = 0; i < this.skills.length; i++) {
      this.updateSkillNameGlobal(i);
      this.updateSkillDescriptionGlobal(i);
    }
    
    for (let i = 0; i < this.skills.length; i++) {
      const skill = this.skills[i];
      if (!skill.name.trim()) {
        promptAction.showToast({
          message: `请填写技能 ${i + 1} 的名称`,
          duration: 2000
        });
        this.currentSkillIndex = i;
        return false;
      }
      
      if (!skill.description.trim()) {
        promptAction.showToast({
          message: `请填写技能 ${i + 1} 的描述`,
          duration: 2000
        });
        this.currentSkillIndex = i;
        return false;
      }
    }
    return true;
  }

  // 开始分配技能
  handleStartAllocation(): void {
    if (!this.validateSkills()) {
      return;
    }
    
    console.info('开始自定义技能分配');
    console.info(`总技能数: ${this.totalSkills}`);
    console.info(`每人分配: ${this.skillsPerPlayer}`);
    console.info('技能列表:', this.skills);
    
    // 跳转到分配结果页面
    router.pushUrl({
      url: 'pages/CustomSkillAllocation',
      params: {
        skills: JSON.stringify(this.skills),
        totalSkills: this.totalSkills.toString(),
        skillsPerPlayer: this.skillsPerPlayer.toString()
      }
    }).then(() => {
      console.info('跳转到自定义技能分配页面成功');
    }).catch((err: Error) => {
      console.error('跳转失败:', err);
      promptAction.showToast({
        message: '页面跳转失败，请重试',
        duration: 2000
      });
    });
  }

  // 返回自定义模式页面
  handleBack(): void {
    router.back();
  }

  // 渲染技能类型选择器
  @Builder
  SkillTypeSelector(index: number) {
    Scroll() {
      Row() {
        ForEach(this.skillTypes, (item: SkillTypeOption) => {
          Button(item.label, { type: ButtonType.Normal })
            .padding({ left: 12, right: 12, top: 6, bottom: 6 })
            .fontSize(14)
            .fontColor(this.skills[index].type === item.value ? Color.White : '#666666')
            .backgroundColor(this.skills[index].type === item.value ? '#007DFF' : '#F5F5F5')
            .borderRadius(16)
            .margin({ right: 8 })
            .stateEffect(true)
            .onClick(() => this.updateSkillType(index, item.value))
        })
      }
      .padding({ left: 16, right: 16 })
    }
    .scrollable(ScrollDirection.Horizontal)
    .scrollBar(BarState.Off)
    .width('100%')
    .height(44)
    .margin({ top: 8 })
  }

  // 渲染单个技能输入卡片
  @Builder
  SkillInputCard(skill: CustomSkill, index: number) {
    Column() {
      // 技能标题
      Row() {
        Text(`技能 ${index + 1}`)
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
      .margin({ bottom: 16 })

      // 技能名称输入
      Column() {
        Text('技能名称')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor('#666666')
          .margin({ bottom: 8 })
        
        TextInput({
          placeholder: '请输入技能名称',
          text: this.skillNameInputs[index] || skill.name
        })
        .width('100%')
        .height(44)
        .backgroundColor(Color.White)
        .border({
          width: 1,
          color: '#E5E5E5',
          radius: 8
        })
        .padding({ left: 12, right: 12 })
        .fontSize(16)
        .fontColor('#1A1A1A')
        .onChange((value: string) => {
          this.updateSkillNameLocal(index, value);
        })
        .onEditChange((isEditing: boolean) => {
          if (!isEditing) {
            // 失去焦点时保存到全局状态
            this.updateSkillNameGlobal(index);
          }
        })
      }
      .margin({ bottom: 16 })

      // 技能描述输入
      Column() {
        Text('技能描述')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor('#666666')
          .margin({ bottom: 8 })
        
        TextArea({
          placeholder: '请输入技能描述',
          text: this.skillDescInputs[index] || skill.description
        })
        .width('100%')
        .height(80)
        .backgroundColor(Color.White)
        .border({
          width: 1,
          color: '#E5E5E5',
          radius: 8
        })
        .padding({ left: 12, right: 12, top: 8, bottom: 8 })
        .fontSize(14)
        .fontColor('#1A1A1A')
        .maxLines(3)
        .onChange((value: string) => {
          this.updateSkillDescriptionLocal(index, value);
        })
        .onEditChange((isEditing: boolean) => {
          if (!isEditing) {
            // 失去焦点时保存到全局状态
            this.updateSkillDescriptionGlobal(index);
          }
        })
      }
      .margin({ bottom: 16 })

      // 技能类型选择
      Column() {
        Text('技能类型')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor('#666666')
          .margin({ bottom: 8 })
        
        this.SkillTypeSelector(index)
      }
    }
    .padding({ top: 20, bottom: 20, left: 20, right: 20 })
    .backgroundColor(Color.White)
    .borderRadius(12)
    .border({
      width: 1,
      color: '#E5E5E5',
      radius: 12
    })
    .margin({ bottom: 16 })
    .shadow({
      radius: 4,
      color: '#0000000D',
      offsetX: 0,
      offsetY: 2
    })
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
        Text('输入自定义技能')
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
            Text('自定义技能输入')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#1A1A1A')
              .margin({ bottom: 12 })
            
            Row() {
              Circle({ width: 8, height: 8 })
                .fill('#007DFF')
                .margin({ right: 12 })
              Column() {
                Text(`总技能数: ${this.totalSkills} 个`)
                  .fontSize(16)
                  .fontColor('#1A1A1A')
                  .margin({ bottom: 4 })
                Text(`每人分配: ${this.skillsPerPlayer} 个技能`)
                  .fontSize(14)
                  .fontColor('#666666')
              }
              .flexGrow(1)
            }
            .width('100%')
            .margin({ bottom: 16 })
            
            Text('请为每个技能填写名称、描述并选择类型：')
              .fontSize(14)
              .fontColor('#666666')
          }
          .padding({ top: 24, bottom: 24, left: 20, right: 20 })
          .backgroundColor('#F8F9FA')
          .borderRadius(16)
          .margin({ top: 20, left: 16, right: 16, bottom: 24 })

          // 技能输入列表
          Column() {
            ForEach(this.skills, (skill: CustomSkill, index: number) => {
              this.SkillInputCard(skill, index)
            })
          }
          .padding({ left: 16, right: 16 })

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
            .margin({ top: 24, bottom: 40 })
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