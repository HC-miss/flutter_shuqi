#  高仿书旗小说 Flutter 版

### 简介

这是一个用Flutter写的书旗小说客户端。

主要实现的功能有：
- 框架：App常用的Tab框架，UI根据系统字体设定自适应；
- 书城：3D轮播、菜单、五种通过API配置的卡片样式；
- 小说详情：导航栏样式切换动效、高斯模糊效果、文字伸缩；
- 书架：顶部云彩动效、导航栏样式切换动效、书籍展示；
- 我的：未登录/登录状态切换，菜单展示；
- 登录：获取验证码、用户登录、用户状态缓存、用户注销；
- 阅读：文章加载、横向翻页、菜单展示。

所有功能都是用Dart写的，iOS和Android的代码复用率达到了100%

原作者地址项目：[高仿书旗小说 Flutter 版](https://github.com/jayden320/flutter_shuqi)

我只是用新的库重写。

### 安装

1. Clone the repo

```cmd  
$ git clone https://github.com/huanxsd/flutter_shuqi.git  
$ cd flutter_shuqi    
```

2. Running

```cmd  
$ flutter run  
```  

### License

MIT

### 版本

```cmd  
Flutter 3.32.8 • channel stable • https://github.com/flutter/flutter.git  
Framework • revision edada7c56e (3 weeks ago) • 2025-07-25 14:08:03 +0000  
Engine • revision ef0cd00091 (3 weeks ago) • 2025-07-24 12:23:50 -0700  
Tools • Dart 3.8.1 • DevTools 2.45.1  
```  

### 疑问与记录

上下滚动翻页和左右翻页逻辑相同。

左右翻页仿真不会，是不是都得用canvas画呢？  
可参考[flutter_novel](https://github.com/lwlizhe/flutter_novel)，[Flutter实现一个小说阅读APP（可能是目前交互最好的阅读APP）？](https://juejin.cn/post/7075669274013990920)我看不懂。

小说导入是解析完直接入库呢，还是直接保存到本地用的时候实时解析呢？  
小说自定义章节区分规则，这个总不能实时写库吧（保存原文件实时解析？）。

仍然没有解决文字双端对齐导致缩进参差的问题。  
可能调整为等宽字体，就不需要双端对齐了。


### 最后

如果你喜欢这个项目，欢迎给我一个star 😁😁😁