# k-stats-dist

K1644 · 概率分布 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

连续概率分布 PDF 与 CDF 求值（正态、指数、均匀分布），校验尺度与区间参数并保证 PDF>=0、CDF∈[0,1]。

## 架构与安装

根门面 [`stats_dist.k`](stats_dist.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import stats_dist;`：

```sh
k add kense-labs/k-stats-dist --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](stats_dist.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：分布种类 0..3、参数合法性与自变量取值共 36 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
