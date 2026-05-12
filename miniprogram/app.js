// app.js
App({
  onLaunch() {
    // 小程序启动时执行
    console.log('小程序启动成功');
  },
  
  globalData: {
    userInfo: null,
    // 自定义技能数据存储
    customSkills: [],
    customAllocationCount: 0
  }
})
