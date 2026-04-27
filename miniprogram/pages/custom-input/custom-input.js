// pages/custom-input/custom-input.js
Page({
  data: {
    totalSkills: 10,
    skills: [],
    skillTypes: ['active', 'passive', 'ultimate', 'special'],
    currentSkillIndex: 0
  },

  onLoad: function(options) {
    const total = parseInt(options.total) || 10;
    const skills = [];
    
    for (let i = 0; i < total; i++) {
      skills.push({
        id: i + 1,
        name: '',
        description: '',
        type: 'active'
      });
    }
    
    this.setData({
      totalSkills: total,
      skills: skills
    });
  },

  // 技能名称输入
  onNameInput: function(e) {
    const index = e.currentTarget.dataset.index;
    const value = e.detail.value;
    const skills = this.data.skills;
    skills[index].name = value;
    this.setData({ skills: skills });
  },

  // 技能描述输入
  onDescriptionInput: function(e) {
    const index = e.currentTarget.dataset.index;
    const value = e.detail.value;
    const skills = this.data.skills;
    skills[index].description = value;
    this.setData({ skills: skills });
  },

  // 技能类型选择
  onTypeChange: function(e) {
    const index = e.currentTarget.dataset.index;
    const value = e.detail.value;
    const skills = this.data.skills;
    skills[index].type = this.data.skillTypes[value];
    this.setData({ skills: skills });
  },

  // 验证所有技能
  validateSkills: function() {
    for (let i = 0; i < this.data.skills.length; i++) {
      const skill = this.data.skills[i];
      if (!skill.name || !skill.description) {
        wx.showToast({
          title: `第${i + 1}个技能信息不完整`,
          icon: 'none',
          duration: 2000
        });
        return false;
      }
    }
    return true;
  },

  // 完成输入
  handleComplete: function() {
    if (!this.validateSkills()) {
      return;
    }
    
    // 保存到全局数据
    const app = getApp();
    app.globalData.customSkills = this.data.skills;
    
    wx.navigateTo({
      url: '/pages/custom-allocation/custom-allocation'
    });
  },

  // 返回上一页
  handleBack: function() {
    wx.navigateBack({
      delta: 1
    });
  }
});
