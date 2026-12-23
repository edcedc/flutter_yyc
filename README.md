# flutter_yyc

**版本：1.1.0**（`pubspec.yaml` → `version: 1.1.0+2`）

基于 [flutter-base / common](https://github.com/Tangerine-TBE/flutter-base) 的 Flutter **MVVM 脚手架 1.1**。

网络示例统一对接 **玩 Android（WanAndroid）开放 API**，官方文档：  
https://www.wanandroid.com/blog/show/2  

基址：`https://wanandroid.com/`（见 `lib/api/api.dart`）。

适合：拉下来就能跑，看清冷启动 / 路由 / Dio / Bean / 分页 / 登录 Cookie / 上传下载进度 / 屏幕适配 / 文字自适应 的完整链路，再换成自己的业务接口。

这是本人合成的一个小中型项目的 Flutter 开发框架，基本复制改个包名就可以使用，可以快速开发，5 分钟就能摸熟流程，符合各大应用开发场景。  
`ControllerSplash._goNext()` 改成你实际业务入口即可；也可以在 `UIHelper.initialRoute` 改成新的入口。

### 1.1 相对 1.0

| 项 | 说明 |
| --- | --- |
| `auto_size_text` | 依赖已接入；登录页等用 `AutoSizeText` 做文字自适应（防溢出） |
| 文档 | 补充 AutoSizeText 用法；版本号升至 **1.1.0** |


## 环境要求

- Flutter SDK `>=3.3.0`
- Android Studio / Xcode（按需）
- 能访问外网（玩 Android + httpbin 上传下载 Demo）

```bash
flutter pub get
flutter run
```

唯一入口：`lib/main.dart`。

---

## 5 分钟上手

1. `flutter pub get` → `flutter run`
2. 冷启动：原生闪屏 → Flutter `/splash`（权限）→ **`PageTestApi`（默认落地页）**
3. 顶部「请求类型」：GET / POST / Upload / Download；下方还有玩 Android 全量按钮
4. 上传下载会出**进度条**，控制台 `LogUtils` 约每 5% 打一条进度
5. 侧栏可进「列表示例」「登录页」

开发期启动目标：`ControllerSplash._goNext()` → `UIHelper.startTest()`。  
改回登录/主页分流时只改这一处。

---

## 业务流程（1.1）

```text
main.dart
  └─ AppLauncher.launch(DevLauncherStrategy)
       ├─ Storage.init（SharedPreferences）
       ├─ 竖屏锁定 / 系统栏样式
       └─ MyApp（GetMaterialApp）
            ├─ BuildConfig ← 启动策略（isDebug / 代理）
            ├─ initialRoute = /splash
            └─ UIHelper.getPages() 注册路由

冷启动：
  原生 LaunchTheme（drawable/splash）
    → PageSplash（同图 assets/images/splash.png）
    → 申请相机 / 相册权限（可拒绝后继续）
    → 【1.1 默认】UIHelper.startTest() → PageTestApi
```

### 调用链（网络）

```text
玩 Android：
  Page → Controller.apiLaunch(WanAndroidRepo.xxx)
       → BaseRepo.requestOnFuture(Api.xxx, format: DataBean/PageBean)
       → SampleDioProxy + Cookie + WanAndroidInterceptor
       → Bean JSON 展示

上传 / 下载（httpbin Demo）：
  Page → TransferRepo.upload* / downloadDemo
       → ApiRepository.uploadFile(Bytes) / download + ProgressListener
       → 进度条 + LogUtils
```

### 路由一览

| 路由 | 页面 | 说明 |
| --- | --- | --- |
| `/splash` | `PageSplash` | 启动图 + 权限 + 分流 |
| `/test` | `PageTestApi` | **玩 Android + 请求类型调试（1.1 默认落地）** |
| `/demo_list` | `PageDemoList` | TitleBar + 下拉刷新 / 上拉加载（本地模拟） |
| `/login` | `PageLogin` | 登录 Demo（本地模拟，非玩 Android） |
| `/main` | `PageMain` | 主页占位 |

跳转：`UIHelper.startTest` / `startDemoList` / `startLogin` / `startMain`。

### 登录说明（两套，别混）

| 场景 | 实现 | 说明 |
| --- | --- | --- |
| **玩 Android 登录** | `WanAndroidRepo.login` + `PageTestApi` | 真接口；Cookie 用于收藏等 |
| **脚手架登录页** | `LoginRepo.login`（本地模拟） | 任意非空账号密码；`TokenManager.persistLogin` |

---

## 目录与文件说明（1.1）

```text
lib/
  main.dart                 # 入口 → AppLauncher
  app_launcher.dart         # 引擎初始化、竖屏、Storage、runApp
  mar/my_app.dart           # GetMaterialApp、GLoading、多语言、Refresh 默认配置
  api/
    api.dart                # 玩 Android 基址/路径 + httpbin 上传下载 Demo URL
    ui_helper.dart          # 路由注册与页面跳转
  config/
    build_config.dart       # 运行时：isDebug / 代理 / token（不存 host）
    save_key.dart           # SharedPreferences key（含 password）
    token_manager.dart      # 登录态读写 / clearSession / persistLogin
    screen_adapt.dart       # ScreenUtil 设计稿尺寸（默认 375×812）
  http/
    sample_dio_proxy.dart   # 默认 Dio：Api.host + Cookie + 拦截器
    wan_android_interceptor.dart  # errorCode→code 解包
    debug_log_interceptor.dart    # Debug 请求日志
  strategy/
    base_sample_launcher_strategy.dart
    dev_launcher_strategy.dart    # 开发环境 isDebug / 代理
  mvvm/
    base_repo.dart          # → SampleDioProxy
    base_controller.dart    # apiLaunch 错误处理、401 踢登录
    model/
      base_response_bean.dart
      data_bean.dart        # 默认复用实体
      page_bean.dart        # 分页
      rsp_page_probe.dart
    repository/
      wan_android_repo.dart # 玩 Android 全量用例
      transfer_repo.dart    # 上传/下载 + 进度 Log
      login_repo.dart       # 脚手架模拟登录
    controller/             # 与 page 一一对应
    page/
      page_splash.dart / page_test_api.dart / page_demo_list.dart
      page_main.dart / login/page_login.dart  # 登录页示例 AutoSizeText
  widgets/
    app_title_bar.dart      # 可挂 buildAppBar 的 AppBar
    refresh_list_view.dart
    future_container.dart
    dropdown_language_widget.dart
  translation/              # GetX 多语言
  utils/                    # LogUtils、PermissionHelper
  res/colors.dart
android/ / ios/             # 原生启动图、签名等
```

资源（`pubspec.yaml`，目录**不递归**）：

```yaml
assets:
  - assets/
  - assets/images/
```

---

## 玩 Android API 用例表

文档编号对齐 [玩 Android 开放 API](https://www.wanandroid.com/blog/show/2)。  
路径：`lib/api/api.dart`；实现：`wan_android_repo.dart`；按钮：`PageTestApi`。

| 文档 | 说明 | Method | 路径 / 参数 | 返回 Bean | Repo |
| --- | --- | --- | --- | --- | --- |
| 1.1 | 首页文章列表 | GET | `article/list/{page}/json`（page 从 **0**） | `PageBean` | `articleList` |
| 1.2 | 首页 banner | GET | `banner/json` | `List<DataBean>` | `banner` |
| 1.3 | 常用网站 | GET | `friend/json` | `List<DataBean>` | `friend` |
| 1.4 | 搜索热词 | GET | `hotkey/json` | `List<DataBean>` | `hotKey` |
| 1.5 | 置顶文章 | GET | `article/top/json` | `List<DataBean>` | `topArticle` |
| 2.1 | 体系 | GET | `tree/json` | `List<DataBean>` | `tree` |
| 3.1 | 导航 | GET | `navi/json` | `List<DataBean>` | `navi` |
| 4.1 | 项目分类 | GET | `project/tree/json` | `List<DataBean>` | `projectTree` |
| 4.2 | 项目列表 | GET | `project/list/{page}/json?cid=`（page 从 **1**） | `PageBean` | `projectList` |
| 5.1 | 登录 | POST form | `user/login` | `DataBean` | `login` |
| 5.3 | 退出 | GET | `user/logout/json` | `DataBean` | `logout` |
| 6.1 | 收藏列表 | GET | `lg/collect/list/{page}/json`（需 Cookie） | `PageBean` | `collectList` |
| 7.1 | 搜索 | POST form | `article/query/{page}/json`（`k`） | `PageBean` | `search` |
| 11 | 问答 | GET | `wenda/list/{page}/json`（page 从 **1**） | `PageBean` | `wenda` |
| 15.1 | 公众号列表 | GET | `wxarticle/chapters/json` | `List<DataBean>` | `wxChapters` |

### 请求类型 Demo（已补齐）

`PageTestApi` 顶部各保留一种代表；玩 Android **无公开上传**，传输用 **httpbin**：

| 类型 | 代表按钮 | URL / 说明 | Repo |
| --- | --- | --- | --- |
| GET | 1.2 banner | 玩 Android | `WanAndroidRepo.banner` |
| GET 分页 | 1.1 文章列表 | 玩 Android | `articleList` |
| POST form | 7.1 搜索 | 玩 Android | `search` |
| UPLOAD bytes | 进度条 + Log | `Api.demoUpload` = `https://httpbin.org/post` | `TransferRepo.uploadBytes` |
| UPLOAD file | 临时文件再传 | 同上 | `uploadTempFile` |
| DOWNLOAD | 约 200KB | `Api.demoDownload` = `https://httpbin.org/bytes/204800` | `downloadDemo` |

进度：页面 `LinearProgressIndicator` + `LogUtils`（约每 5%）。  
底层：`ApiRepository.uploadFile` / `uploadFileBytes` / `download`（`ProgressListener`）。

### Bean 约定

| 类型 | 用途 |
| --- | --- |
| `BaseResponseBean<T>` | 外层 `errorCode` / `errorMsg` / `data`（拦截器解包） |
| `DataBean` | 默认业务实体 |
| `PageBean` | 分页 |

```dart
final data = await apiLaunch(wanAndroidRepo.banner);
final page = await apiLaunch(() => wanAndroidRepo.articleList(page: 0));
```

---

## 屏幕适配（flutter_screenutil）

**已接入**：`MyApp` 外层包 `ScreenUtilInit`，设计稿尺寸在 `lib/config/screen_adapt.dart`（默认 **375 × 812**）。

```dart
import 'package:flutter_screenutil/flutter_screenutil.dart';

Container(
  width: 100.w,   // 按设计稿宽度缩放
  height: 48.h,   // 按设计稿高度缩放
  padding: EdgeInsets.all(12.r),
  child: Text('标题', style: TextStyle(fontSize: 16.sp)),
);
```

| 写法 | 含义 |
| --- | --- |
| `100.w` | 宽：相对设计稿宽度 |
| `48.h` | 高：相对设计稿高度 |
| `16.sp` | 字号（受 `minTextAdapt` 约束） |
| `12.r` | 圆角 / 一般等比 |

改设计稿只改 `ScreenAdapt.designSize`。须在 `ScreenUtilInit` 之下使用 `.w/.sp`。

---

## 文字自适应（auto_size_text）— 1.1

依赖：`pubspec.yaml` → `auto_size_text: ^3.0.0`  
示例：`lib/mvvm/page/login/page_login.dart`（标题 / 副标题 / 按钮文案）。

与 ScreenUtil 分工：

| 方案 | 解决什么 |
| --- | --- |
| `.sp` / `.w` | 按设计稿整体缩放布局与字号 |
| `AutoSizeText` | **同一布局内**文字过长时自动缩小，避免 Truncate / 溢出 |

```dart
import 'package:auto_size_text/auto_size_text.dart';

AutoSizeText(
  '很长的标题或翻译文案',
  maxLines: 1,
  minFontSize: 12,
  style: TextStyle(fontSize: 18.sp), // 可与 ScreenUtil 一起用
);
```

常用参数：`maxLines`、`minFontSize`、`overflow: TextOverflow.ellipsis`、`group`（多行同组同步缩放）。

---

## 换成自己的业务

1. 改 `Api.host` 与路径（或新建 Api）
2. 新建 `XxxRepo extends BaseRepo`
3. `UIHelper` 注册页面；`ControllerSplash` 改分流
4. 上传下载：把 `TransferRepo` 的 URL 换成自己的，进度回调可复用
5. 登录：`LoginRepo` 换真接口，或继续用 `WanAndroidRepo.login`
6. 设计稿尺寸：改 `ScreenAdapt.designSize`
7. 易溢出文案：用 `AutoSizeText`（参考 `page_login.dart`）

---

## 启动图更换

同步替换：

- `assets/images/splash.png`
- `android/.../drawable/splash.png`、`android12splash.png`
- `ios/.../LaunchImage.imageset/LaunchImage*.png`
- （可选）`LaunchBackground.imageset/background.png`

---

## 签名与打包

版本号：`pubspec.yaml` → `version: 1.1.0+2`（`+` 前 versionName，后 versionCode）。

### Android

```bash
flutter build apk --release --target-platform android-arm64
flutter build apk --release --split-per-abi
flutter build apk --debug
flutter build appbundle --release --target-platform android-arm64
```

APK 产物名：`YYC_*_release_*.apk`（见 `android/app/build.gradle.kts`）。

### iOS（需 macOS）

```bash
flutter build ipa --release
# 或
flutter build ios --release
```

### 清理重打

```bash
flutter clean && flutter pub get
flutter build apk --release --target-platform android-arm64
```

---

## 1.1 能力速查

| 能力 | 说明 |
| --- | --- |
| MVVM + GetX | `common` + `BaseEmptyPage` / `BaseController` |
| 玩 Android | `Api` + `WanAndroidRepo` + Cookie |
| 请求类型 | GET / POST form / Upload / Download |
| 传输进度 | `TransferRepo` + 进度条 + Log |
| 屏幕适配 | `ScreenUtilInit` + `.w` / `.h` / `.sp`（`ScreenAdapt`） |
| 文字自适应 | `auto_size_text` → `AutoSizeText`（登录页示例） |
| 标题栏 / 抽屉 | `buildAppBar` / `buildDrawer` + `AppTitleBar` |
| 下拉刷新 | `RefreshListView` |
| 多语言 | `Messages` + `LanguageHelper` |
| 竖屏 | `AppLauncher` |
| 包体积 | `ndk.abiFilters` → `arm64-v8a` |

---

## License / 致谢

- 玩 Android API：https://www.wanandroid.com  
- MVVM 基座：https://github.com/Tangerine-TBE/flutter-base  
- 文字自适应：https://pub.dev/packages/auto_size_text  

本仓库为 **脚手架 1.1** 学习用途；对接玩 Android 请遵守其接口使用规范。
