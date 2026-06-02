// 五子棋技能数据模型
export interface GomokuSkill {
  id: number;
  name: string;
  description: string;
  type: 'active' | 'passive' | 'ultimate' | 'special';
  cooldown?: number; // 冷却回合数
  cost?: number; // 能量消耗
  usageLimit?: number; // 使用次数限制
  isVictoryCondition?: boolean; // 是否为胜利条件
}

// 53个五子棋技能数据（已删除引力、债务）
export const ALL_GOMOKU_SKILLS: GomokuSkill[] = [
  {
    id: 1,
    name: '平移',
    description: '将自己的1颗棋子向相邻的空白格移动1步。不能移动后形成"长连"（超过五子连线）。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 2,
    name: '禁忌之地',
    description: '在某个空格放置一个标记，双方都不能在此落子，持续3回合。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 3,
    name: '生长',
    description: '选择一条直线，在该直线上所有空格长出你的棋子（如果该方向已有2颗以上你的子）。',
    type: 'ultimate',
    usageLimit: 1
  },
  {
    id: 4,
    name: '腐蚀',
    description: '将对手的一颗棋子变为"腐化棋子"，这颗棋子不能参与构成"活三"、"冲四"等杀招（视为障碍）。',
    type: 'active',
    cooldown: 5
  },
  {
    id: 5,
    name: '净化',
    description: '移除任意一个"禁忌之地"标记或"腐蚀"效果。',
    type: 'active',
    cooldown: 2
  },
  {
    id: 6,
    name: '裂变',
    description: '以你刚下的棋子为中心，在十字方向各延伸出一颗同色棋子。',
    type: 'active',
    cost: 4
  },
  {
    id: 7,
    name: '冻结',
    description: '让对手上一颗下的棋子冻结，在接下来的2回合内不能作为"活三"或"冲四"的一部分。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 8,
    name: '转移',
    description: '选择自己的一颗棋子和一个空格，将该棋子直接转移到空格处，原位置变为空。',
    type: 'active',
    cooldown: 2
  },
  {
    id: 9,
    name: '壁垒',
    description: '在一条直线上生成一道持续2回合的"墙"，棋子无法越过这堵墙形成连线。',
    type: 'ultimate',
    usageLimit: 1
  },
  {
    id: 10,
    name: '吞噬',
    description: '下一手，你下的棋子会吞噬周围8格内所有敌我棋子，把它们变成你的棋子。',
    type: 'ultimate',
    cost: 0, // 消耗所有能量
    usageLimit: 1
  },
  {
    id: 11,
    name: '集束',
    description: '当你的某个"活二"保持3回合未被破坏，你直接获胜。',
    type: 'passive',
    isVictoryCondition: true
  },
  {
    id: 12,
    name: '献祭',
    description: '牺牲自己的3颗棋子（移除），获得一次额外的"连击"机会。',
    type: 'active',
    cost: 3 // 移除3颗棋子
  },
  {
    id: 13,
    name: '繁荣',
    description: '每形成一个新的"活二"，获得1点能量；每形成"活三"，获得2点能量。',
    type: 'passive'
  },
  {
    id: 14,
    name: '审判',
    description: '如果棋盘上存在一个十字形状（中心点为空格，上下左右都是你的棋子），你直接获胜。',
    type: 'passive',
    isVictoryCondition: true
  },
  {
    id: 15,
    name: '同化',
    description: '若你在某一手棋后，棋盘上你的棋子数量多于对手10颗以上，你立即获胜。',
    type: 'passive',
    isVictoryCondition: true
  },
  {
    id: 16,
    name: '绝望之壁',
    description: '如果你连续3手都没有让对手形成新的"活三"，你直接获胜。',
    type: 'passive',
    isVictoryCondition: true
  },
  {
    id: 17,
    name: '天选',
    description: '开局时随机获得一个隐藏任务（如"第一颗下在天元"、"前五手不重复使用技能"），完成后永久获得一个强力被动。',
    type: 'special'
  },
  {
    id: 18,
    name: '涅槃',
    description: '当你只剩最后3颗棋子时（手数极多时），你可以移除自己所有棋子，重新获得30颗棋子并从零开始布局。',
    type: 'ultimate',
    usageLimit: 1
  },
  {
    id: 19,
    name: '交换',
    description: '选择自己的一颗棋子和对方的一颗棋子（均非三三/四四禁手点），交换它们的位置。',
    type: 'active',
    usageLimit: 1
  },
  {
    id: 20,
    name: '移除',
    description: '从棋盘上移除任意一颗自己的棋子（通常是堵死自己棋路的废棋）。',
    type: 'active',
    cooldown: 2
  },
  {
    id: 21,
    name: '回溯',
    description: '将任意1颗棋子（己方或对方）退回其上一手的位置。可用于破坏对手的"四三"杀招。',
    type: 'active',
    cooldown: 5
  },
  {
    id: 22,
    name: '成型',
    description: '立即在自己的某个"活二"（两端无阻挡的两个连子）中间补上一子，使其变为"活三"。',
    type: 'active',
    cost: 2
  },
  {
    id: 23,
    name: '拆迁',
    description: '移除任意一颗棋子（可以是对方的），该位置变为不可下的"坑"。',
    type: 'active',
    usageLimit: 2
  },
  {
    id: 24,
    name: '复制',
    description: '在空格处复制一颗对方刚下的棋子，颜色变为己方。',
    type: 'active',
    cooldown: 4
  },
  {
    id: 25,
    name: '镜像',
    description: '在对称位置落下一颗己方棋子（以棋盘中心为对称点）。若该位置已有棋子则无法使用。',
    type: 'special',
    usageLimit: 1
  },
  {
    id: 26,
    name: '拆解',
    description: '强制移除对手的一个"活二"中的一颗棋子，让对手的攻势消失。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 27,
    name: '聚变',
    description: '将周围3x3范围内的所有棋子（不分敌我）全部移除。',
    type: 'ultimate',
    usageLimit: 1
  },
  {
    id: 28,
    name: '连击',
    description: '使用后，本回合可以连续下2颗棋子。',
    type: 'active',
    cooldown: 4
  },
  {
    id: 29,
    name: '抢手',
    description: '强制获得一次额外的行动机会，对手跳过下一回合。',
    type: 'active',
    cost: 3
  },
  {
    id: 30,
    name: '延时',
    description: '对手的下一手必须在5秒内落子，超时则随机空过。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 31,
    name: '预知',
    description: '使用后，你可以提前看到对手下一回合的落子位置（系统高亮显示），你可据此调整策略。',
    type: 'active',
    cooldown: 2
  },
  {
    id: 32,
    name: '记忆抹除',
    description: '对手忘记自己最近3步棋的思考路径（界面隐藏他最近3步的历史记录）。',
    type: 'special'
  },
  {
    id: 33,
    name: '加速',
    description: '本回合及下回合，你的每一步思考时间上限翻倍，对手减半。',
    type: 'active',
    cooldown: 5
  },
  {
    id: 34,
    name: '暂停',
    description: '让计时器暂停30秒，你获得额外的思考时间。',
    type: 'active',
    usageLimit: 1
  },
  {
    id: 35,
    name: '轮回',
    description: '强制将上一步棋取消，双方回到上上回合结束时的局面，但双方技能CD状态不变。',
    type: 'ultimate',
    usageLimit: 1
  },
  {
    id: 36,
    name: '借时',
    description: '从下回合起，你每步减少2秒思考，换取对手下回合减少5秒。',
    type: 'active',
    cooldown: 3
  },
  {
    id: 37,
    name: '终焉',
    description: '游戏立即进入"读秒阶段"（每步限时5秒），持续到游戏结束。',
    type: 'special'
  },
  {
    id: 38,
    name: '洞察',
    description: '查看对手下一手棋的期望落点（由AI根据对手惯用策略推荐）。',
    type: 'active',
    cooldown: 4
  },
  {
    id: 39,
    name: '致盲',
    description: '对手在下一回合无法看到棋盘上的"冲四"、"活三"等高亮提示（如果有）。',
    type: 'active',
    cooldown: 2
  },
  {
    id: 40,
    name: '真视',
    description: '永久获得查看对手技能冷却时间的能力。',
    type: 'passive'
  },
  {
    id: 41,
    name: '迷雾',
    description: '在棋盘上随机3个位置制造迷雾，对手看不见那里的棋子，持续2回合。',
    type: 'active',
    cooldown: 5
  },
  {
    id: 42,
    name: '读心',
    description: '随机获取对手手牌中未使用的主动技能名称。',
    type: 'active',
    cost: 1
  },
  {
    id: 43,
    name: '误导',
    description: '向对手发送一个虚假的棋盘高亮提示（显示某个虚假的"四三"点），持续1回合。',
    type: 'special'
  },
  {
    id: 44,
    name: '鹰眼',
    description: '下一手，你可以看到所有能让你直接获胜的点（如连五、活四等）。',
    type: 'active',
    usageLimit: 1
  },
  {
    id: 45,
    name: '回忆',
    description: '显示对手最近一次使用技能的位置和类型。',
    type: 'passive'
  },
  {
    id: 46,
    name: '标记',
    description: '选择一个坐标，若对手未来3回合内有落子于此，你会提前收到通知。',
    type: 'active',
    cooldown: 4
  },
  {
    id: 47,
    name: '沉默',
    description: '使对手在2回合内无法使用任何主动技能。',
    type: 'active',
    cooldown: 4
  },
  {
    id: 48,
    name: '窃取',
    description: '下一手，对手为你下棋（系统强制对手在一个对你最有利的位置落子）。',
    type: 'active',
    cooldown: 5
  },
  {
    id: 49,
    name: '假动作',
    description: '你展示一个技能，但实际上并不使用。对手会以为你使用了，并可能做出错误应对。',
    type: 'special'
  },
  {
    id: 50,
    name: '悔意',
    description: '强制对手收回他刚下的棋（但你的上一手不可收回）。',
    type: 'active',
    cooldown: 4
  },
  {
    id: 51,
    name: '心理崩溃',
    description: '对手下一手必须使用他冷却中的某个技能（若无可用的则跳过）。',
    type: 'active',
    cooldown: 6
  },
  {
    id: 52,
    name: '模仿',
    description: '复制对手上一次使用的主动技能，并且你可以立即使用它。',
    type: 'active',
    cost: 0 // 需要对手使用过技能
  },
  {
    id: 53,
    name: '嘲讽',
    description: '对手下一回合无法防守你的"活二"，只能下在其他位置（系统限制）。',
    type: 'active',
    cooldown: 4
  }
];

// 玩家技能分配结果
export interface PlayerSkills {
  playerName: string;
  skills: GomokuSkill[];
}

// 技能分配结果
export interface SkillAllocationResult {
  player1: PlayerSkills;
  player2: PlayerSkills;
  allocationTime: string;
}

// 随机选择技能函数
export function selectRandomSkills(skills: GomokuSkill[], count: number): GomokuSkill[] {
  if (count >= skills.length) {
    return [...skills];
  }
  
  const shuffled = [...skills].sort(() => Math.random() - 0.5);
  return shuffled.slice(0, count);
}

// 分配技能给两方
export function allocateSkillsToPlayers(): SkillAllocationResult {
  // 从53个技能中随机选择20个
  const selectedSkills = selectRandomSkills(ALL_GOMOKU_SKILLS, 20);
  
  // 打乱顺序
  const shuffledSkills = [...selectedSkills].sort(() => Math.random() - 0.5);
  
  // 平均分配给两方
  const player1Skills = shuffledSkills.slice(0, 10);
  const player2Skills = shuffledSkills.slice(10, 20);
  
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