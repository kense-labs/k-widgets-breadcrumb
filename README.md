# k-widgets-breadcrumb

K1237 · 路径导航 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

面包屑路径导航截断器，点击祖先层级时精确回退深度并禁止跨越当前深度或禁用态导航。

## 架构与安装

根门面 [`widgets_breadcrumb.k`](widgets_breadcrumb.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import widgets_breadcrumb;`：

```sh
k add kense-labs/k-widgets-breadcrumb --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](widgets_breadcrumb.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前路径深度、目标层级与禁用标记共 48 组面包屑导航验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
