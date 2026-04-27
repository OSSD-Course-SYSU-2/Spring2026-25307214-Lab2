// 台球技能数据模型
export interface BilliardsSkill {
  id: number;
  name: string;
  description: string;
  type: 'active' | 'passive' | 'ultimate' | 'special';
  cooldown?: number; // 冷却回合数
  cost?: number; // 能量消耗
  usageLimit?: number; // 使用次数限制
}

// 16个台球技能数据
export const ALL_BILLIARDS_SKILLS: BilliardsSkill[] = [
  {
    id: 1,
    name: '杆尾定杆',
    description: '使用球杆尾部（小头端，无皮头）击打母球。此端摩擦力极小，可使母球撞击目标球后几乎完全停止，实现精确定杆效果。',
    type: 'active',
    cooldown: 2
  },
  {
    id: 2,
    name: '跳球大师',
    description: '本次击球，你被允许合法地进行一次跳球，即使母球与最近障碍球的间距小于一颗球直径（通常规则要求大于一颗球）。裁判认可该技巧。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 3,
    name: '安全球转换',
    description: '击球前声明"安全球"。若你合法击入己方球，该球不计入袋，裁判将其取出放回原置球点（或台面中心点），且你失去继续击球权；但对方不获得自由球。',
    type: 'special',
    usageLimit: 2
  },
  {
    id: 4,
    name: '临时移除障碍',
    description: '选择一颗非母球、非黑八的球（可以是对方或己方的），裁判将其从台面拿起并暂放于台边，在你本次击球结束后再放回原位。用于清空路线。',
    type: 'active',
    cooldown: 4
  },
  {
    id: 5,
    name: '双杆连击',
    description: '你获得连续两次击球权。第一次击球后，母球完全静止，你进行第二次击球，中间不交换对手。两次进球均有效。',
    type: 'ultimate',
    usageLimit: 1
  },
  {
    id: 6,
    name: '强制长台',
    description: '本次击球后，对手的下一杆必须击打台面上离母球最远的那颗本方球（若多颗等距，对手任选）。裁判用口头或激光笔指示。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 7,
    name: '借力反弹',
    description: '本次击球，你声明母球将先撞击库边一次（至少一次），再撞击己方目标球。此行为不判犯规（通常必须先碰本方球），仅此一杆有效。',
    type: 'active',
    cooldown: 2
  },
  {
    id: 8,
    name: '精确手摆位移',
    description: '你可以用手直接移动母球到当前母球位置周围20厘米内的任意空闲位置（不得贴其他球），视为一次合法调整，用于微调走位。',
    type: 'active',
    cooldown: 2
  },
  {
    id: 9,
    name: '换花色权',
    description: '当你还有多颗球未清时，你可以声明将台面上剩余的己方球与对方球的花色互换（已入袋的球不计）。黑八的击打权不变。裁判执行花色标记交换。',
    type: 'ultimate',
    usageLimit: 1
  },
  {
    id: 10,
    name: '跳过回合',
    description: '你主动放弃本次击球权。随即，对手必须连续击打两杆（中间不换你）。对手两杆独立进行；若第一杆犯规，第二杆取消并交换球权。',
    type: 'active',
    cooldown: 4
  },
  {
    id: 11,
    name: '指定窄袋',
    description: '你声明一个袋口为"窄袋"。对手的下一次击球中，该袋口的有效宽度裁判主观判定为缩小一半（只有精确进袋才算）。无机械改变，仅靠裁判裁定。',
    type: 'special',
    usageLimit: 2
  },
  {
    id: 12,
    name: '轻推贴库球',
    description: '当你的目标球贴库时，你可以用杆头直接抵住母球缓慢推击（不拉杆出杆），使母球缓缓推动贴库球入袋。此动作通常判连击犯规，此技能豁免一次。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 13,
    name: '对手球做障碍',
    description: '选择一颗对方的花色球，你可以将其手动移动到台面上任意不影响你当前击球的位置（不得直接阻挡你当前要打的路线）。裁判同意后，用于后续牵制。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 14,
    name: '母球悬空击打',
    description: '你可以用手将母球拿起，悬空于台面上方不超过1厘米处，然后正常出杆击打母球，使母球下落砸向目标球。此方式模拟跳球但更可控，裁判判为合法。',
    type: 'special',
    usageLimit: 1
  },
  {
    id: 15,
    name: '反弹连击',
    description: '本次击球中，母球（或被你击中的目标球）每合法撞击库边一次，你在本杆结束后获得一次额外的击球权，最多累积3次额外击球权。',
    type: 'ultimate',
    usageLimit: 1
  },
  {
    id: 16,
    name: '保留球权',
    description: '如果你本次击球有进球，你可以选择不继续击球，而是将球权交给对手。对手必须从你留下的局面开始击打。用于战术性停杆。',
    type: 'passive'
  },
  {
    id: 17,
    name: '黑八拨袋',
    description: '当你仅剩黑八，且黑八静止时与任意袋口的最短距离小于10厘米（约一拳宽），你可以不经击打，直接用手将黑八拨入该袋口，立即获胜。裁判认可为"手中球"规则变体。',
    type: 'ultimate',
    usageLimit: 1
  }
];

// 玩家技能分配结果
export interface PlayerSkills {
  playerName: string;
  skills: BilliardsSkill[];
}

// 技能分配结果
export interface SkillAllocationResult {
  player1: PlayerSkills;
  player2: PlayerSkills;
  allocationTime: string;
}

// 随机选择技能函数
export function selectRandomSkills(skills: BilliardsSkill[], count: number): BilliardsSkill[] {
  if (count >= skills.length) {
    return [...skills];
  }
  
  const shuffled = [...skills].sort(() => Math.random() - 0.5);
  return shuffled.slice(0, count);
}

// 分配技能给两方（从16个技能中选择10个，平均分配）
export function allocateBilliardsSkillsToPlayers(): SkillAllocationResult {
  // 从16个技能中随机选择10个
  const selectedSkills = selectRandomSkills(ALL_BILLIARDS_SKILLS, 10);
  
  // 打乱顺序
  const shuffledSkills = [...selectedSkills].sort(() => Math.random() - 0.5);
  
  // 平均分配给两方（每方5个）
  const player1Skills = shuffledSkills.slice(0, 5);
  const player2Skills = shuffledSkills.slice(5, 10);
  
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
}