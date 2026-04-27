// pages/billiards-mode/billiards-mode.js
Page({
  data: {

  },

  // 开始分配按钮点击事件
  handleStartAllocation: function() {
    console.log('开始分配按钮被点击');
    wx.navigateTo({
      url: '/pages/billiards-allocation/billiards-allocation',
      fail: function(err) {
        console.error('跳转失败:', err);
        wx.showToast({
          title: '页面跳转失败',
          icon: 'none',
          duration: 2000
        });
      }
    });
  },

  // 返回首页
  handleBack: function() {
    console.log('返回首页');
    wx.navigateBack({
      delta: 1
    });
  },

  onLoad: function(options) {

  }
});
