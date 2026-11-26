# 负片小丑 / Negative Joker

<p align="center">
  <img src="assets/2x/j_negative_joker.png" alt="负片小丑 / Negative Joker" width="142" />
</p>

<p align="center">
  <b>一款为《小丑牌》（Balatro）添加「负片小丑」的 Steamodded 模组</b><br/>
  <i>A Steamodded mod for Balatro that adds the Rare "Negative Joker".</i>
</p>

<p align="center">
  <a href="#简体中文">简体中文</a> · <a href="#english">English</a>
</p>

---

## 简体中文

### 简介

**负片小丑（Negative Joker）** 是一张全新设计的**稀有（Rare）**小丑牌，用于将场上已有的**负片（Negative）**版本在盲注之间重新分配到更有价值的白板小丑上——非常适合把贴歪在过渡牌上的负片“搬家”到核心小丑身上，用完三次后自动销毁，不占后期槽位。

---

### 卡牌设定与机制

| 属性 | 设定 |
| :--- | :--- |
| **卡牌名称** | 负片小丑（`Negative Joker`） |
| **稀有度** | 稀有（Rare） |
| **商店售价** | `$8` |
| **触发时机** | 每次**选择盲注**时（小盲注 / 大盲注 / Boss 盲注；跳过盲注不触发） |
| **核心效果** | 随机选取场上 1 张拥有**负片**的小丑牌，移除其负片效果，并转移给场上随机 1 张**没有任何版本（白板）**的小丑牌 |
| **次数与销毁** | 初始可用 **3 次**（牌面动态显示剩余次数）；第 3 次转移完成后自动销毁自身 |
| **条件不足处理** | 若场上不存在合法的转出方或白板接收方，则**不触发效果、不扣减剩余次数** |

#### 详细规则与边界说明

- **接收方筛选**：仅转移给**无任何版本**的小丑牌（不会覆盖已有的闪箔、全息、多彩版本），且**严格排除「负片小丑」自身**（避免自毁时导致负片凭空消失）。
- **转出方筛选**：允许场上任意带有负片的小丑牌作为转出方，**包括「负片小丑」自身**（如果它自身带有负片，可将其转移给其他白板小丑）。
- **联动与贴纸兼容**：
  - **蓝图 / 头脑风暴**：不兼容（`blueprint_compat = false`）。
  - **永恒（Eternal）**：不兼容（`eternal_compat = false`），避免 3 次用尽后无法自毁的矛盾。
  - **易腐（Perishable）/ 租借（Rental）**：默认兼容。
- **同帧保护**：与其他同样在“选择盲注”时触发摧毁效果的小丑（如仪式匕首、疯狂）共存时，会自动跳过即将被摧毁的小丑，防止负片转移到正在销毁的牌上。

---

### 模组配置项

进入游戏主界面 **`模组 (Mods)` → `Negative Joker` → `配置 (Config)`**，可自由切换以下开关（退出模组菜单后自动保存）：

- **获得时默认附带负片效果**（默认：**关闭**）
  - **开启后**：每次新获得「负片小丑」（商店购买、补充包拿取、塔罗/幻灵生成等）时，会自动为其附加**负片**版本；卡牌描述也会同步显示对应提示。
  - **满槽位购买支持**：开启该开关时，即使当前小丑槽位已满（如 `5/5`），仍可直接从商店购买或从补充包中选择「负片小丑」。
  - **防重复触发**：仅在首次获得时生效一次，从 Boss 盲注削弱恢复或读档时不会重复附魔。

---

### 安装方法

#### 前置依赖

1. [Lovely Injector](https://github.com/ethangreen-dev/lovely-injector)（建议 `v0.9.0` 及以上）
2. [Steamodded (SMODS)](https://github.com/Steamodded/smods)（`>= 1.0.0~BETA-0827c`）

#### 安装步骤

1. 下载本仓库（点击右上角 `Code` → `Download ZIP` 并解压，或直接 `git clone`）。
2. 将整个 `NegativeJoker` 文件夹放入《小丑牌》的 `Mods` 目录：
   - **Windows**：`%AppData%\Balatro\Mods\NegativeJoker`
   - **macOS**：`~/Library/Application Support/Balatro/Mods/NegativeJoker`
   - **Linux / Steam Deck**：`~/.local/share/Steam/steamapps/compatdata/2379780/pfx/drive_c/users/steamuser/AppData/Roaming/Balatro/Mods/NegativeJoker`
3. 启动游戏，在主菜单的 **模组（Mods）** 中确认 `Negative Joker` 已成功加载。

---

### 目录结构

```text
NegativeJoker/
├── LICENSE                     # The Unlicense（公有领域开源协议）
├── README.md                   # 中英双语说明文档
├── NegativeJoker.json          # Steamodded 模组元数据
├── config.lua                  # 默认配置文件
├── main.lua                    # 核心逻辑、配置界面与小丑牌注册
├── localization/
│   ├── zh_CN.lua               # 简体中文本地化
│   └── en-us.lua               # 英文本地化
└── assets/
    ├── 1x/
    │   ├── j_negative_joker.png  # 1x 卡面贴图 (71×95)
    │   └── icon.png              # 1x 模组图标 (34×34)
    └── 2x/
        ├── j_negative_joker.png  # 2x 卡面贴图 (142×190)
        └── icon.png              # 2x 模组图标 (68×68)
```

### 作者与开源协议

- **作者**：`yiyi`
- **协议**：采用 [The Unlicense](LICENSE) 发布至公有领域——任何人可无任何限制地自由复制、修改、分发或用于商业与非商业用途，无需保留署名或源码。

---

## English

### Overview

**Negative Joker** is a **Steamodded** mod for **Balatro** that adds a new **Rare** Joker designed to relocate the **Negative** edition between Jokers across blinds. It lets you salvage Negative editions stuck on filler Jokers and move them onto editionless core Jokers—then destroys itself after 3 transfers so it never clogs your late-game Joker slots.

---

### Card Stats & Mechanics

| Property | Details |
| :--- | :--- |
| **Name** | Negative Joker (`负片小丑`) |
| **Rarity** | Rare |
| **Cost** | `$8` |
| **Trigger** | When any **Blind** is selected (Small / Big / Boss; skipping does not trigger) |
| **Effect** | Removes **Negative** from a random Negative Joker and applies it to another random **editionless** Joker |
| **Uses & Self-Destruct** | Starts with **3** transfers (remaining count is shown on the card); destroys itself immediately after the 3rd transfer |
| **Unmet Condition** | If no valid source or editionless target exists, nothing happens and **no transfer charge is consumed** |

#### Rules & Edge Cases

- **Valid Targets**: Only Jokers with **no edition** (Foil, Holographic, and Polychrome Jokers are never overwritten), and **never Negative Joker itself** (preventing a Negative edition from being lost on self-destruction).
- **Valid Sources**: Any Joker carrying the Negative edition, **including Negative Joker itself**.
- **Compatibility & Stickers**:
  - **Blueprint / Brainstorm**: Incompatible (`blueprint_compat = false`).
  - **Eternal**: Incompatible (`eternal_compat = false`).
  - **Perishable / Rental**: Compatible by default.
- **Same-Tick Safety**: Automatically ignores Jokers already queued for destruction (`getting_sliced`, e.g., Ceremonial Dagger / Madness) on the same Blind selection.

---

### Mod Configuration

Open **`Mods` → `Negative Joker` → `Config`** in-game to toggle settings (saved automatically when closing the Mods menu):

- **Default Negative on Obtain** (Default: **OFF**)
  - **When enabled**: Newly obtained copies of Negative Joker automatically gain the **Negative** edition, and the card description updates to reflect this behavior.
  - **Full-Slot Purchase Support**: While enabled, you can still buy Negative Joker from the shop or pick it from a Buffoon Pack even when your Joker slots are full (e.g., `5/5`).
  - **Single-Grant Protection**: Triggers only once on initial acquisition; recovering from a debuff or reloading a saved run will never re-apply Negative.

---

### Installation

#### Requirements

1. [Lovely Injector](https://github.com/ethangreen-dev/lovely-injector) (`v0.9.0+` recommended)
2. [Steamodded (SMODS)](https://github.com/Steamodded/smods) (`>= 1.0.0~BETA-0827c`)

#### Steps

1. Download or clone this repository.
2. Place the `NegativeJoker` folder into your Balatro `Mods` directory:
   - **Windows**: `%AppData%\Balatro\Mods\NegativeJoker`
   - **macOS**: `~/Library/Application Support/Balatro/Mods/NegativeJoker`
   - **Linux / Steam Deck**: `~/.local/share/Steam/steamapps/compatdata/2379780/pfx/drive_c/users/steamuser/AppData/Roaming/Balatro/Mods/NegativeJoker`
3. Launch Balatro and verify that **Negative Joker** appears in the **Mods** menu.

---

### Author & License

- **Author**: `yiyi`
- **License**: Released into the public domain under [The Unlicense](LICENSE) — free to copy, modify, publish, use, sell, or distribute for any purpose with zero restrictions.
