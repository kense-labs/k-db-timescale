# k-db-timescale

K0655 · 时序扩展接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

TimescaleDB time_bucket 超表时序分桶聚合器，按正桶宽将非负时间戳对齐至桶起点并统计目标桶总和。

## 架构与安装

根门面 [`db_timescale.k`](db_timescale.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import db_timescale;`：

```sh
k add kense-labs/k-db-timescale --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](db_timescale.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：桶宽 0..4、目标桶索引 0..3 与采样集合共 40 组超表分桶查询。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
