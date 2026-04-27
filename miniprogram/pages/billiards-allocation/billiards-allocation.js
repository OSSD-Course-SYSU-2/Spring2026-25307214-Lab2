// pages/billiards-allocation/billiards-allocation.js
const billiardsSkill = require('../../utils/billiardsSkill.js');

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
      const result = billiardsSkill.allocateBilliardsSkillsToPlayers();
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
