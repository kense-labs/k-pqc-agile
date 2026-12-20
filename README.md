# k-pqc-agile

K2020 · 密码敏捷与迁移策略 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

密码敏捷与后量子迁移策略引擎：NIST 安全级别 (L1/L3/L5) 评估、CNSA 2.0 合规审查（要求 ML-KEM-1024 + ML-DSA-87）与跨纪元抗降级保护。

## 架构与安装

根门面 [`pqc_agile.k`](pqc_agile.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pqc_agile;`：

```sh
k add kense-labs/k-pqc-agile --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](pqc_agile.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：策略模式 (0=混合过渡/1=强制PQC/2=CNSA2.0/3=非法) x KEM算法 (0..4) x SIG算法 (0..4) x 前纪元级别 (0/1/3) 共 300 组策略状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
