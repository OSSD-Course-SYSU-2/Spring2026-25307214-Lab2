// pages/gomoku-allocation/gomoku-allocation.js
const gomokuSkill = require('../../utils/gomokuSkill.js');

Page({
  data: {
    allocationResult: null,
    isAllocating: false,
    showResult: false
  },

  onLoad: function(options) {
    // 页面加载时初始化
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
      const result = gomokuSkill.allocateSkillsToPlayers();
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

  // 获取技能类型标签
  getSkillTypeLabel: function(type) {
    const typeMap = {
      'active': '主动',
      'passive': '被动',
      'ultimate': '大招',
      'special': '特殊'
    };
    return typeMap[type] || '未知';
  },

  // 获取技能类型颜色
  getSkillTypeColor: function(type) {
    const colorMap = {
      'active': '#007DFF',
      'passive': '#34C759',
      'ultimate': '#FF3B30',
      'special': '#AF52DE'
    };
    return colorMap[type] || '#8E8E93';
  },

  // 获取技能类型背景色
  getSkillTypeBgColor: function(type) {
    const bgColorMap = {
      'active': '#E6F2FF',
      'passive': '#E6F7E9',
      'ultimate': '#FFE6E6',
      'special': '#F2E6FF'
    };
    return bgColorMap[type] || '#F2F2F7';
  },

  // 返回上一页
  handleBack: function() {
    wx.navigateBack({
      delta: 1
    });
  }
});
