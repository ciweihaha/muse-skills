# 登录甲骨文和谷歌云服务器

用 SSH 密钥登录用户的甲骨文东京节点和谷歌云服务器。直连优先，内网走 Tailscale。以下命令 2026-12-11 全部实测通过。

## 密钥

- 私钥：`~/.ssh/id_oracle_20261208`，RSA 2048，2026-12-08 生成，备注 `ssh-key-2026-12-08`，指纹 `SHA256:H6jnXjyVOZmFZVgxk923R3G5qfUDUQ6iAMgWY/Nm8dc`。
- 公钥副本：`~/workspace/id_oracle_20261208.pub`。私钥内容绝不写进技能、聊天记录或报告里；公钥本身是公开的，装新服务器时直接用它。
- 私钥权限必须是 600。沙箱重建会丢 `/root/.ssh/known_hosts`，首次连一台机器时加 `-o StrictHostKeyChecking=accept-new` 重新认一次主机。

## 机器清单

| 机器 | 地址 | 用户 | 系统 | 备注 |
|---|---|---|---|---|
| 甲骨文主节点 instance-20261208-1929 | 129.203.188.7，内网 100.92.45.92 | ubuntu | Ubuntu 24.04.5 | 东京 ap-tokyo-1，代理节点在上面 |
| 甲骨文备用节点 instance-20261208-1925 | 168.110.35.12 | ubuntu | Ubuntu 24.04.5 | 东京 ap-tokyo-1，没装 Tailscale，只能走公网 SSH，上面没跑代理 |
| 谷歌云 instance-20261209-170108 | 35.212.232.22 | ssh-key-2026-12-08 | Ubuntu 26.10 | 没装代理 |
| 谷歌云 instance-20261209-170412 | 35.212.240.109 | ssh-key-2026-12-08 | Ubuntu 26.10 | 没装代理 |

## 登录方法

直连（沙箱出口正常时直接通）：

```bash
ssh -i ~/.ssh/id_oracle_20261208 ubuntu@129.203.188.7
ssh -i ~/.ssh/id_oracle_20261208 ubuntu@168.110.35.12
ssh -i ~/.ssh/id_oracle_20261208 ssh-key-2026-12-08@35.212.232.22
ssh -i ~/.ssh/id_oracle_20261208 ssh-key-2026-12-08@35.212.240.109
```

走内网（只用于主节点）：沙箱普通网络到不了 100.x，必须走出口代理 3130 的 CONNECT 隧道。`~/workspace/ssh-proxy.py` 会读当前 `$HTTPS_PROXY` 的口令：

```bash
ssh -o ProxyCommand="python3 ~/workspace/ssh-proxy.py %h %p" -i ~/.ssh/id_oracle_20261208 ubuntu@100.92.45.92
```

登上去先对一下 `hostname`，跟上表对不上就停手，别在错机器上操作。

## 出口代理断了怎么办

直连报连接超时、重置，或者内网那条报 `Operation not permitted`，多半是出口代理（hatch-egress-proxy:3130）断了。过去都是自己恢复，等就行，别反复重试。代理通的时候 SSH 也通，代理断的时候 WinRM 也断，是一回事。

## 给新服务器装这把密钥

把公钥追加到服务器上的 `~/.ssh/authorized_keys`（`.ssh` 目录 700，`authorized_keys` 600），再用上面命令登录验证。公钥全文：

```
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQD2WT9KM3YtggTT4Sjs8Sj8NDcI5KprPd1ouviC33g4CMLe55gpDwF4mJrZE8jrDXoHfpXqPFtePjkfvlFTgYGoqKEGS/23zFBV7d2YZxpQC6wwG3/5KuAn4XAiSEIzv894KHHq9QPx7XNMUzcCatRA6o8v0UL+IrsW6A1P2ZUGZGNPYcQnW4ypbDH+0XlhQni8BrcV2GGunZuT/aT7bwoVlWvQi9q637ltG96FDvkpX+fMD0/hs6FhRQB2ZkK1achzcgEQtoejrYJQu6PWcjj8rYCRLYEraYnTOkjTePtBrkSv/fKS4FC4W4Gdc7Y8VRN4Zdq7AlyBPzw3xCAaNS87 ssh-key-2026-12-08
```

## 登不上去的两台旧机器

- oracle-1（100.107.219.60）和 oracle-2（100.69.2.108）：SSH 能通，但这把密钥被拒，上面从来没装过这把公钥。不要反复试。
- 解决办法只能是用户在那两台机器的 `~/.ssh/authorized_keys` 里加上面的公钥，或者提供原来那把私钥。加好后立刻登录验证，再按用户 2026-11-25 的决定把旧东京节点升级成 Vision。
