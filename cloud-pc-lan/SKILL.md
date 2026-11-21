# 连云电脑（Tailscale 虚拟局域网 + WinRM）

## 先说清楚：云电脑不在家里局域网里

- 云电脑是天翼云上的一台远程机器（nm6b2-ydn-8c16g，Windows Server 2022），不在家里 192.168.1.x 局域网里，家里和它之间没有网线、也没有同一个路由器。
- 连通靠的是 Tailscale 尾网——一台虚拟局域网。尾网里的每台设备各拿一个 100.x 的内网地址，互相之间像在同一个局域网里一样连通（能直连就直连，直连不了走中继）。
- 所以“通过局域网连云电脑”实际是：这台 VM → Tailscale 尾网 → 云电脑的 100.x 内网地址 → WinRM 端口 5985。

## 拓扑

```
Tailscale 尾网（虚拟局域网）
  这台 VM               100.117.32.115
  云电脑               100.123.171.106（nm6b2-ydn-8c16g，Windows Server 2022）
  台式机（联想笔记本）   100.109.57.109
  Oracle / GCP 服务器

家里局域网 192.168.1.x（华为 V175，网关 192.168.1.1）——云电脑不在这里
  台式机 192.168.1.7 ── USB adb ──▶ 平板 192.168.1.23
```

## 连云电脑

- 云电脑 Tailscale 地址 100.123.171.106，WinRM 端口 5985（HTTP，不是 HTTPS），用户 Administrator，从不休眠，开机自动登录。
- 密码只走 `WINRM_PASS` 环境变量，绝不写进文件、聊天记录或技能里。
- 工具是 `~/workspace/.venv-winrm`（pywinrm）和 `~/workspace/dt.py`。验连通：

  `WINRM_PASS=<密码> ~/workspace/.venv-winrm/bin/python ~/workspace/dt.py cloud "hostname"`

  通了会返回 `NM6B2-YDN-8C16G`。
- 跑一条 PowerShell 命令：`dt.py cloud "<命令>"`。跑脚本文件：`dt.py cloud -f <文件.ps1>`。
- 单条命令约 3000 字符上限，超长就写进 .ps1 文件再跑。`.ps1` 文件要带 UTF-8 BOM，不然云电脑上的 PowerShell 会报解析错误。
- 在 bash 双引号里写 PowerShell 命令时，把 `$` 转义成 `\$`，或者整段用单引号包起来。
- 传文件不走 WinRM：云电脑自己从网上拉安装包，GitHub 直链慢，用 ghfast.top 镜像；HuggingFace 用 hf-mirror。

## 这台 VM 是怎么进尾网的

- VM 上的 Tailscale 是受限的代理包装：没有入站连接，不支持 `tailscale ping`、`tailscale netcheck`，流量走中继。
- 流量走运行环境的出口代理（hatch-egress-proxy），`dt.py` 每次都从 `$HTTPS_PROXY` 现取口令、把端口换成 3130 再连。每次调用代理口令都会换，不要用上一次 shell 里的旧口令。
- 要在别的机器上查尾网状态（`tailscale status`、`tailscale ping`、`tailscale netcheck`），用 WinRM 在台式机或云电脑上跑，不要在这台 VM 上跑。

## 云电脑的特点

- 只测 Windows 应用，不装模拟器。用户说过两次。
- 对称 NAT，Tailscale 打洞失败，和台式机之间只能走中继，延迟 300 毫秒到 1.3 秒。这是正常的，不要迁 Headscale。
- 云电脑出口 IPv6 到 Cloudflare 不通，物理网卡的 IPv6 已禁掉（恢复用 `Enable-NetAdapterBinding -ComponentID ms_tcpip6`）。
- 云电脑上跑着 Ollama（127.0.0.1:11434，模型 qwen2.5:1.5b），供 UnBox 字幕翻译用；取票服务 YSP-TicketPush 也跑在这里（计划任务，每 2 小时）。

## 常见问题

- 隧道断了（ProxyError、RemoteDisconnected、ReadTimeout）就等一等再试，过去都是自己恢复。不要连续猛试。定时任务每 10 分钟探测一次，通了会报回来。
- WinRM 连不上先确认 `WINRM_PASS` 在同一个 shell 里设好了，再确认云电脑的 Tailscale 在线。云电脑从不休眠，一般不是机器睡了。
- 第二台云电脑 100.109.112.69 连不上是正常的，要用户在它上面点一次首次连接确认。
- 不要重启云电脑。卡住了按用户立的规矩重启再继续测——云电脑已设自动登录，重启后直进桌面。

## 相关技能

- [device-connections](device-connections/SKILL.md)：三台测试设备的完整连接手册（台式机 WinRM、云电脑 WinRM、平板 adb）。
- [tailscale-network](tailscale-network/SKILL.md)：尾网现状、直连与中继、UPnP、DERP、路由器。
- [github-pat-ops](github-pat-ops/SKILL.md)：GitHub PAT 操作（本仓库的上传用的就是它）。
