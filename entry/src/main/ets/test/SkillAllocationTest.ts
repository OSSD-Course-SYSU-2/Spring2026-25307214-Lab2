import { ALL_GOMOKU_SKILLS, allocateSkillsToPlayers, selectRandomSkills } from '../model/GomokuSkill';

// 测试技能分配功能
export function testSkillAllocation(): void {
  console.info('=== 五子棋技能分配测试 ===');
  
  // 测试1: 验证技能总数
  console.info(`总技能数: ${ALL_GOMOKU_SKILLS.length}`);
  console.assert(ALL_GOMOKU_SKILLS.length === 53, '技能总数应为53个');
  
  // 测试2: 验证技能类型分布
  const skillTypes = ALL_GOMOKU_SKILLS.reduce((acc, skill) => {
    acc[skill.type] = (acc[skill.type] || 0) + 1;
    return acc;
  }, {} as Record<string, number>);
  
  console.info('技能类型分布:', skillTypes);
  
  // 测试3: 测试随机选择技能
  const selectedSkills = selectRandomSkills(ALL_GOMOKU_SKILLS, 20);
  console.info(`随机选择了 ${selectedSkills.length} 个技能`);
  console.assert(selectedSkills.length === 20, '应选择20个技能');
  
  // 测试4: 验证没有重复技能
  const skillIds = selectedSkills.map(skill => skill.id);
  const uniqueIds = new Set(skillIds);
  console.info(`唯一技能数: ${uniqueIds.size}`);
  console.assert(uniqueIds.size === 20, '选择的技能应该都是唯一的');
  
  // 测试5: 测试技能分配
  const allocationResult = allocateSkillsToPlayers();
  console.info(`分配时间: ${allocationResult.allocationTime}`);
  console.info(`玩家1技能数: ${allocationResult.player1.skills.length}`);
  console.info(`玩家2技能数: ${allocationResult.player2.skills.length}`);
  
  console.assert(allocationResult.player1.skills.length === 10, '玩家1应有10个技能');
  console.assert(allocationResult.player2.skills.length === 10, '玩家2应有10个技能');
  
  // 测试6: 验证技能没有重复分配
  const allAssignedSkills = [...allocationResult.player1.skills, ...allocationResult.player2.skills];
  const assignedSkillIds = allAssignedSkills.map(skill => skill.id);
  const uniqueAssignedIds = new Set(assignedSkillIds);
  console.info(`总分配技能数: ${allAssignedSkills.length}, 唯一技能数: ${uniqueAssignedIds.size}`);
  console.assert(allAssignedSkills.length === 20, '总共应分配20个技能');
  console.assert(uniqueAssignedIds.size === 20, '分配的技能应该都是唯一的');
  
  // 测试7: 显示部分分配的技能
  console.info('玩家1的前3个技能:');
  allocationResult.player1.skills.slice(0, 3).forEach((skill, index) => {
    console.info(`  ${index + 1}. ${skill.name} (${skill.type}) - ${skill.description.substring(0, 30)}...`);
  });
  
  console.info('玩家2的前3个技能:');
  allocationResult.player2.skills.slice(0, 3).forEach((skill, index) => {
    console.info(`  ${index + 1}. ${skill.name} (${skill.type}) - ${skill.description.substring(0, 30)}...`);
  });
  
  console.info('=== 测试完成 ===');
}

// 运行测试
testSkillAllocation();