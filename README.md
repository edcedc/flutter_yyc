# flutter_yyc

基于 `common`（flutter-base）的 Flutter MVVM 登录示例脚手架。

## 运行

```bash
flutter run
```

入口只有 `lib/main.dart`。接口基址与路由统一在 `lib/api/api.dart`；`BuildConfig` 只存运行时状态（debug / 代理 / token），不再存 host。

## 目录结构

```
lib/
  api/           # Api 基址/路由 + UIHelper 跳转
  config/        # BuildConfig / Token / SaveKey
  http/          # DioProxy + 拦截器
  mvvm/          # Page / Controller / Repo / Model
  strategy/      # 启动策略（host 取自 Api）
  translation/   # 多语言
  widgets/       # FutureContainer 等
```

## 冷启动流程

原生闪屏 → Flutter `/splash`（权限）→ 有 token 进 `/main`，否则 `/login`
