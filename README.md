# 红蜘蛛REDAgent暂停工具

暂停红蜘蛛电子教室 REDAgent.exe 进程的小工具，附带防复活监控功能。

## 功能

- **暂停进程**：挂起 REDAgent.exe 所有线程，进程仍在后台但不消耗资源
- **防复活监控**：自动检测被守护进程唤醒的新进程并再次暂停
- **覆盖全面**：同时处理 REDAgent.exe、RedSpider.exe、REDServer.exe

## 使用方法

1. 下载本仓库的 ZIP 或直接克隆
2. 右键 `suspend_redagent.bat` → **以管理员身份运行**
3. 脚本会自动暂停当前所有红蜘蛛相关进程
4. **保持窗口开启** = 持续防复活监控
5. **关闭窗口** = 停止监控
6. 如需恢复，重启电脑即可

## 文件说明

| 文件 | 说明 |
|---|---|
| `suspend_redagent.bat` | 主脚本（双击运行，需管理员权限） |
| `pssuspend.exe` | Sysinternals PsSuspend 工具（32位） |
| `pssuspend64.exe` | Sysinternals PsSuspend 工具（64位） |

## 依赖

- [PsSuspend](https://learn.microsoft.com/sysinternals/downloads/pssuspend) — 微软 Sysinternals 官方工具

## 许可证

MIT License
