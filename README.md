# 终端麻将 · 4人推倒胡 (Terminal Mahjong)

零依赖跨平台（**Windows / macOS / Linux**）终端 **4人推倒胡麻将**，完整支持 136 张标准国标牌堆、碰/明杠/暗杠/补杠、点炮与自摸、七对子/碰碰胡/清一色/混一色/杠上开花/门前清番型结算、实时听牌提示、智能 AI、摸鱼暗黑主题与老板键，以及 **公网 6 位房间码联机 / 局域网自动发现**。

---

## 快速安装

### 一键安装（推荐）

- **macOS / Linux**：
  ```bash
  curl -fsSL https://raw.githubusercontent.com/tui-game/mahjong/main/install.sh | bash
  ```

- **Windows（PowerShell，推荐使用 Windows Terminal）**：
  ```powershell
  irm https://raw.githubusercontent.com/tui-game/mahjong/main/install.ps1 | iex
  ```

---

## 怎么玩

### 1. 公网在线约局（直连 `tui-game.me`，支持 1~4 人 + 空位自动补 AI）

```bash
mj --online --name 张三          # 开公网麻将房（获 6 位房间码）
mj --online 482913 --name 李四   # 输入 6 位房间码入座
mj --online quick --name 王五    # 快速匹配
mj --online list                 # 查看公开麻将房
```

> 默认连接 `wss://tui-game.me/ws/mj`；支持 `--server` 或环境变量 `MJ_SERVER` / `TUI_GAME_SERVER` 连接自建中心服（`mj --hub`）。

### 2. 局域网 / 自建服务器

```bash
mj --host --name 张三            # 开设局域网麻将房 (TCP 19900 / UDP 19901)
mj --lan --name 李四             # 自动发现并加入同局域网麻将房
mj --join 192.168.1.100:19900    # 指定地址加入
mj --hub --bind 127.0.0.1 --port 19900  # 启动多房间 WebSocket 中心服
```

### 3. 单机人机（1人 + 3AI）

```bash
mj                               # 默认进阶 AI + 摸鱼暗黑主题
mj --difficulty hard             # 大师级 AI (easy / medium / hard)
mj --theme classic               # 经典高对比绿桌主题
mj --auto --speed 0              # 4 AI 自动对局演示
```

---

## 快捷键

| 按键 | 功能 |
| --- | --- |
| `←` `→` | 选择手牌（光标悬停实时提示听牌） |
| `Enter` | 出牌 / 房主开始 / 准备下一局 |
| `P` | 碰 |
| `G` | 明杠 / 暗杠 / 补杠 |
| `H` | 自摸胡 / 点炮胡 |
| `Space` / `Esc` | 过 |
| `V` | 切换配色（摸鱼暗黑 ↔ 经典绿桌） |
| `S` | 开关音效 |
| `B` / `Tab` | **老板键**（瞬间切换为伪装集群监控界面） |
| `Q` | 退出 / 离开房间 |
