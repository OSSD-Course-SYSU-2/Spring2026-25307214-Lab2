// pages/custom-mode/custom-mode.js
Page({
  data: {
    totalSkills: 10,
    skillsPerPlayer: 5,
    minSkills: 2,
    maxSkills: 50
  },

  // 总技能数输入
  onTotalSkillsInput: function(e) {
    const value = parseInt(e.detail.value) || 0;
    this.setData({
      totalSkills: value
    });
  },

  // 每人技能数输入
  onSkillsPerPlayerInput: function(e) {
    const value = parseInt(e.detail.value) || 0;
    this.setData({
      skillsPerPlayer: value
    });
  },

  // 验证输入
  validateInput: function() {
    const { totalSkills, skillsPerPlayer } = this.data;
    
    if (totalSkills < 2 || totalSkills > 50) {
      wx.showToast({
        title: '总技能数需在2-50之间',
        icon: 'none',
        duration: 2000
      });
      return false;
    }
    
    if (skillsPerPlayer < 1 || skillsPerPlayer > totalSkills / 2) {
      wx.showToast({
        title: '每人技能数不合法',
        icon: 'none',
        duration: 2000
      });
      return false;
    }
    
    if (totalSkills % 2 !== 0) {
      wx.showToast({
        title: '总技能数需为偶数',
        icon: 'none',
        duration: 2000
      });
      return false;
    }
    
    return true;
  },

  // 开始设置
  handleStartSetup: function() {
    if (!this.validateInput()) {
      return;
    }
    
    const { totalSkills, skillsPerPlayer } = this.data;
    
    // 保存到全局数据
    const app = getApp();
    app.globalData.customSkills = [];
    app.globalData.customAllocationCount = skillsPerPlayer;
    
    wx.navigateTo({
      url: `/pages/custom-input/custom-input?total=${totalSkills}`
    });
  },

  // 返回首页
  handleBack: function() {
    wx.navigateBack({
      delta: 1
    });
  },

  onLoad: function(options) {

  }
});
