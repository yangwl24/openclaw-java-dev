# openclaw-java-dev

[![OpenClaw Skill](https://img.shields.io/badge/OpenClaw-Skill-blue)](https://docs.openclaw.ai/tools/creating-skills)
[![Java](https://img.shields.io/badge/Java-17%20%7C%2021-orange)](https://openjdk.org/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-brightgreen)](https://spring.io/projects/spring-boot)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> 整合 OpenClaw 社区多个 Java Skill 的**完整 Java 编程 Skill**，让 AI 助手具备 Java 后端开发、Spring Boot 脚手架、代码审查与构建排错能力。

An integrated [OpenClaw](https://openclaw.ai) Agent Skill for full-stack Java backend development — Java 17/21, Spring Boot 3, Maven/Gradle, code review, and project scaffolding.

## 适用场景

- 创建或扩展 **Spring Boot** 后端项目（单体 / 微服务）
- 编写 Controller、Service、Repository、Entity、DTO
- **Maven / Gradle** 编译、打包、运行报错排查
- Java 代码 **PR / diff 审查**，输出结构化报告
- 学习或实践 **Java 17/21** 新特性（Records、Virtual Threads 等）

## ✨ 整合来源

本 Skill 将 ClawHub 上多个 Java 相关 Skill 的能力合并为一套完整工作流：

| 社区 Skill | 整合能力 |
|-----------|---------|
| [`java`](https://clawhub.ai/ivangdavila/java) (ivangdavila) | 空指针、并发、equals 等常见陷阱 |
| `coding-java` | Java 21+ 新特性、虚拟线程 |
| `java-spring-boot` | 生产级 Spring Boot 3 配置 |
| `java-code-reviewer` | 结构化代码审查报告 |
| `senior-java` | 分层架构、企业级模式 |
| `fullstack-project-creator` | 项目脚手架流程 |

## 功能一览

| 能力 | 说明 |
|------|------|
| 🏗️ 项目脚手架 | Spring Boot 分层结构、`pom.xml`、`application.yml` |
| ☕ 现代 Java | Records、Sealed、Pattern Matching、Virtual Threads |
| 🌱 Spring Boot 3 | REST、JPA、Security、Actuator、OpenAPI |
| 🔨 构建工具 | Maven / Gradle 常用命令与排错 |
| 🔍 代码审查 | 6 维度审查 + Critical / Major / Minor 分级报告 |
| 📋 编码规范 | Google Java Style + 阿里巴巴手册精简版 |

## Skill 信息

| 字段 | 值 |
|------|-----|
| **Skill 名称** | `java-dev` |
| **触发方式** | 自动识别 Java 相关任务，或 `/skill java-dev` |
| **依赖** | `java` / `mvn` / `gradle` 至少其一 |

## 安装

**Linux / macOS / WSL2：**

```bash
git clone https://github.com/yangwl24/openclaw-java-dev.git
cp -r openclaw-java-dev/java-dev ~/.openclaw/workspace/skills/
```

**Windows（OpenClaw 建议用 WSL2）：**

```powershell
git clone https://github.com/yangwl24/openclaw-java-dev.git
Copy-Item -Recurse openclaw-java-dev\java-dev $env:USERPROFILE\.openclaw\workspace\skills\
```

### 验证安装

```bash
openclaw skills list
# 应显示: java-dev
```

加载新 Skill 后，建议开启新会话：

```bash
/new
# 或
openclaw gateway restart
```

## 使用示例

```bash
# 创建 Spring Boot 项目
openclaw agent --message "帮我创建一个 Spring Boot 3 + MySQL 的电商后端项目"

# 代码审查
openclaw agent --message "审查这段 Java 代码的 git diff"

# 构建排错
openclaw agent --message "mvn spring-boot:run 报错了，帮我排查"

# 显式调用
/skill java-dev
```

## 默认技术栈

未指定时，Skill 默认推荐：

- **JDK 17** · **Spring Boot 3.2+** · **Maven** · **MySQL 8** · **MyBatis-Plus / JPA**

会优先遵循项目已有约定，不会强行覆盖。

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

## 相关链接

- [OpenClaw — Creating Skills](https://docs.openclaw.ai/tools/creating-skills)
- [OpenClaw 入门指南（中文）](https://openclawlab.com/zh-cn/docs/start/getting-started/)
- [ClawHub — Java Skills](https://clawhub.ai/skills?search=java)

## 作者

- GitHub: [@yangwl24](https://github.com/yangwl24)

## License

MIT
