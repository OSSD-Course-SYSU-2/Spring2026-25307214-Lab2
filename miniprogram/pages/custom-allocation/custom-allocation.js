// pages/custom-allocation/custom-allocation.js
Page({
  data: {
    allocationResult: null,
    isAllocating: false,
    showResult: false
  },

  onLoad: function(options) {
    // 页面加载时自动开始分配
    this.startAllocation();
  },

  // 随机选择技能
  selectRandomSkills: function(skills, count) {
    if (count >= skills.length) {
      return [...skills];
    }
    
    const shuffled = [...skills].sort(() => Math.random() - 0.5);
    return shuffled.slice(0, count);
  },

  // 分配技能给两方
  allocateCustomSkillsToPlayers: function() {
    const app = getApp();
    const customSkills = app.globalData.customSkills;
    const skillsPerPlayer = app.globalData.customAllocationCount;
    
    // 随机选择技能
    const selectedCount = skillsPerPlayer * 2;
    const selectedSkills = this.selectRandomSkills(customSkills, selectedCount);
    
    // 打乱顺序
    const shuffledSkills = [...selectedSkills].sort(() => Math.random() - 0.5);
    
    // 平均分配给两方
    const player1Skills = shuffledSkills.slice(0, skillsPerPlayer);
    const player2Skills = shuffledSkills.slice(skillsPerPlayer, selectedCount);
    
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
  },

  // 开始分配技能
  startAllocation: function() {
    if (this.data.isAllocating) {
      return;
    }
    
    this.setData({
      isAllocating: true,
      showResult: false
    });
    
    wx.showToast({
      title: '系统正在分配技能...',
      icon: 'loading',
      duration: 1500
    });
    
    // 模拟分配过程
    setTimeout(() => {
      const result = this.allocateCustomSkillsToPlayers();
      this.setData({
        allocationResult: result,
        isAllocating: false,
        showResult: true
      });
      
      wx.showToast({
        title: '分配完成！',
        icon: 'success',
        duration: 2000
      });
    }, 2000);
  },

  // 重新分配
  reallocate: function() {
    this.startAllocation();
  },

  // 返回上一页
  handleBack: function() {
    wx.navigateBack({
      delta: 1
    });
  }
});
