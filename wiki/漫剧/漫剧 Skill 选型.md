---
id: 1798123310005
title: 漫剧 Skill 选型
created_at: 2026-12-24T22:41:49+08:00
updated_at: 2026-12-31T14:27:45+08:00
---

漫剧 Skill 大多是标准 `SKILL.md` 格式，能装进 Claude Code、Codex、WorkBuddy、OpenClaw（龙虾）等智能体。选哪个，主要看它对接哪个视频模型，以及做单集还是长连载。流程背景见 [[/wiki/漫剧/漫剧制作流程|漫剧制作流程]]，几个主流 Skill 的深入比较见 [[/wiki/漫剧/漫剧 Skill 差异对比|漫剧 Skill 差异对比]]。

星数截至 2026-12 中下旬，来自 GitHub 和汇总页。

## 对比

| Skill | 星数 | 擅长 | 运行环境 | 对接的生成模型 |
|---|---|---|---|---|
| [shuohao-skills](https://github.com/eternityspring/shuohao-skills) | 约 7.8k | 小说改编全链路：大纲、人物、美术、剧本、站位、分镜，各阶段有脚本检查质量；能实际生成角色参考图 | 任何能读 `SKILL.md` 并运行脚本的 Agent | MiniMax H3、Seedance；参考图可接 Qwen Image（ComfyUI）、GPT Image 2 |
| [drama-skills](https://github.com/zenstory-ai/drama-skills) | 约 6k | 12 个技能覆盖原著到成片，含剪辑；生成前先预览确认再调用接口；出自真实漫剧工作室 | Claude Code、Codex、Antigravity | 内置 Seedance、GPT Image、MiniMax 语音与配乐，项目文件不绑定供应商 |
| [manju-laoli-skill](https://github.com/lixiaoxiao9888-create/manju-laoli-skill) | 约 4k | 1 个总控加 10 个子技能；开场锁定模型与画幅，资产先锁后分镜；玄幻与真人打戏专项；可导出剪映草稿 | OpenClaw、WorkBuddy、豆包智能体、扣子、Dify、Claude Code、Cursor、Codex | 仅 Seedance 2.6 / 2.5 / 2.0 |
| [Seedance2-Storyboard-Generator](https://github.com/liangdabiao/Seedance2-Storyboard-Generator) | 约 3.1k | 小说转多集剧本，输出 Seedance 时间轴提示词，用尾帧描述衔接下一集；最轻量 | Codex、WorkBuddy、Claude Code，推荐配即梦 CLI | Seedance 2.0、即梦；另有可灵版 |
| [ManjuForge](https://github.com/mengxiujie/manjuforge) | — | 长连载的故事一致性：记忆文件跟踪人设、伏笔、关系 | Claude Code、Codex、Copilot、Hermes | 只出提示词；内置抖音竖屏、优酷横屏、红果竖屏参数 |
| [ai-manju-skills](https://github.com/zhanghao123vip/ai-manju-skills) | 约 1.2k | 21 个题材模板，无依赖 | Claude Code、WorkBuddy，也可粘贴进聊天工具 | 只出提示词 |
| [aigc-film-studio](https://github.com/ifeihong/aigc-film-studio) | — | 跨镜头画面一致性，防换脸、瞬移、死脸，偏电影感 | 通用 Agent | Seedance、Kling、Veo、Nano Banana、GPT Image |
| [DirectorSkill（新海诚风格）](https://github.com/Toni-xie/DirectorSkill) | — | 新海诚画风，角色与画风双重锁定 | Claude Code | Seedance 2.0、小云雀、即梦 |
| [ai-mandrama-skills](https://github.com/cyuanxv/ai-mandrama-skills) | — | 终端一条龙出片，带中文角色配音（edge-tts） | Claude Code | 即梦（Dreamina CLI） |

## 怎么选

- **用 Seedance 或即梦**：生态最好。要全流程且不绑定供应商，选 drama-skills；要规则多、出剪映草稿，选 manju-laoli-skill；要轻量，选 Seedance2-Storyboard-Generator。
- **用可灵、Veo 或 MiniMax**：选 aigc-film-studio 或 shuohao-skills。
- **不想用终端**：manju-laoli-skill 可放进扣子、豆包、Dify；ai-manju-skills 可直接粘贴进聊天工具。
- **30 集以上连载**：ManjuForge 管故事一致性，再配一个管画面一致性的 Skill。
- **发布平台**：ManjuForge、ai-manju-skills 默认按抖音、红果的 9:16 竖屏来做，ManjuForge 也支持优酷横屏。

## 在豆包工作里用

截至 2026-12，豆包工作支持上传含 `SKILL.md` 的技能文件夹或 zip，AI 同事还可以直接填 GitHub 仓库地址添加；对话框里输入 `/` 或 `@` 调用。所以上表的 Skill 格式上都能导入，差别在于能跑到哪一步：

- **只出文本的，可以直接用**：Seedance2-Storyboard-Generator、ManjuForge、ai-manju-skills、DirectorSkill、aigc-film-studio。产出的提示词可以交给豆包工作内置的「创意视频」技能出片，或拿到即梦里生成。
- **官方声明适配豆包的**：manju-laoli-skill。README 写明兼容豆包智能体和扣子，会输出 JSON 并分块防截断；用豆包模型时推荐「分段稳妥模式」，分剧本、资产、分镜投喂、质检 4 步走。
- **依赖本地脚本、命令行或接口的，不确定能跑通**：drama-skills（调用生成接口、本地创作台、剪辑）、shuohao-skills（各阶段 Python 检查脚本、生成参考图）、ai-mandrama-skills（即梦 CLI、edge-tts）。豆包工作的技能可以附带脚本，但官方文档没写明脚本的运行环境和能否调用外部接口，这类 Skill 仍建议放在 Claude Code、Codex 这类有终端的智能体里跑。

以上依据豆包工作帮助中心与各项目 README，未实际测试。
