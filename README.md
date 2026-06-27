# openclaw-java-dev

[![OpenClaw Skill](https://img.shields.io/badge/OpenClaw-Skill-blue)](https://docs.openclaw.ai/tools/creating-skills)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> 整合 OpenClaw 社区多个 Java Skill 的**完整 Java 编程 Skill**，覆盖 Java 17/21、Spring Boot 3、Maven/Gradle、代码审查与项目脚手架。

An integrated [OpenClaw](https://openclaw.ai) Agent Skill for full-stack Java backend development.

## ✨ 整合来源

| 社区 Skill | 整合能力 |
|-----------|---------|
| `java` (ivangdavila) | 空指针、并发、equals 等常见陷阱 |
| `coding-java` | Java 21+ 新特性、虚拟线程 |
| `java-spring-boot` | 生产级 Spring Boot 3 配置 |
| `java-code-reviewer` | 结构化代码审查报告 |
| `senior-java` | 分层架构、企业级模式 |
| `fullstack-project-creator` | 项目脚手架流程 |

## 功能一览

| 能力 | 说明 |
|------|------|
| 🏗️ 项目脚手架 | Spring Boot 分层结构、pom.xml、application.yml |
| ☕ 现代 Java | Records、Sealed、Pattern Matching、Virtual Threads |
| 🌱 Spring Boot 3 | REST、JPA、Security、Actuator、OpenAPI |
| 🔨 构建工具 | Maven / Gradle 常用命令与排错 |
| 🔍 代码审查 | 6 维度审查 + 严重程度分级报告 |
| 📋 编码规范 | Google + 阿里巴巴手册精简版 |

## Skill 信息

| 字段 | 值 |
|------|-----|
| **Skill 名称** | `java-dev` |
| **触发方式** | 自动识别，或 `/skill java-dev` |
| **依赖** | `java` / `mvn` / `gradle` 至少其一 |

## 安装

```bash
git clone https://github.com/yangwl24/openclaw-java-dev.git
cp -r openclaw-java-dev/java-dev ~/.openclaw/workspace/skills/
```

Windows:

```powershell
git clone https://github.com/yangwl24/openclaw-java-dev.git
Copy-Item -Recurse openclaw-java-dev\java-dev $env:USERPROFILE\.openclaw\workspace\skills\
```

验证：

```bash
openclaw skills list
# 应显示: java-dev
```

## 使用示例

```bash
openclaw agent --message "帮我创建一个 Spring Boot 3 + MySQL 的电商后端项目"
openclaw agent --message "审查这段 Java 代码的 git diff"
openclaw agent --message "mvn spring-boot:run 报错了，帮我排查"
/skill java-dev
```

## 目录结构

```
java-dev/
├── SKILL.md                          # 主 Skill 文件
├── scripts/
│   ├── verify-env.ps1                # Windows 环境检测
│   └── verify-env.sh                 # Linux/WSL 环境检测
└── reference/
    ├── coding-standards.md           # 编码规范
    ├── spring-boot-patterns.md       # Spring Boot 模式
    └── code-review-checklist.md      # 代码审查清单
```

## 作者

- GitHub: [@yangwl24](https://github.com/yangwl24)

## License

MIT
