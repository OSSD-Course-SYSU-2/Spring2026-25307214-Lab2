// pages/index/index.js
Page({
  data: {
    
  },

  // 五子棋模式点击
  handleGomokuClick: function() {
    console.log('五子棋模式被点击');
    wx.navigateTo({
      url: '/pages/gomoku-allocation/gomoku-allocation',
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

  // 台球模式点击
  handleBilliardsClick: function() {
    console.log('台球模式被点击');
    wx.navigateTo({
      url: '/pages/billiards-mode/billiards-mode',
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

  // 自定义模式点击
  handleCustomClick: function() {
    console.log('自定义模式被点击');
    wx.navigateTo({
      url: '/pages/custom-mode/custom-mode',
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

  onLoad: function(options) {
    
  }
});
