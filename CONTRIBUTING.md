# 参与天纪研习院建设 / Contributing

欢迎学习者、传统文化研究者及开发者提供可核实的改进建议。贡献不需要先 Star 项目，也不以贡献数量作为资格认证。

## 如何开始

- [报告程序问题](https://github.com/HenryLau0812/tianji-study/issues/new?template=bug_report.yml)
- [提交原文校勘](https://github.com/HenryLau0812/tianji-study/issues/new?template=source_correction.yml)
- [建议课程或功能](https://github.com/HenryLau0812/tianji-study/issues/new?template=feature_request.yml)

先检索现有 Issues，避免重复提交。请勿上传访问口令、API 密钥、个人命盘、真实住址或未经授权的教材。

## 教学贡献

1. 标明书名、版本、PDF 物理页码与印刷页码（如有）。
2. 区分原文、OCR 待校、补充理论和个人解释。
3. 计算题附输入、流派或算法、计算过程、预期与实际结果。
4. 不把命理与风水解释当成科学验证的预测或医疗、法律、金融、工程意见。
5. 引文须核实且符合传播权限；不上传整本第三方扫描资料。

## 代码贡献

请先在 Issue 描述计划，尤其是影响教材、数据结构、AI 服务、依赖或部署流程的修改。使用独立分支，并尽量保持提交范围明确。

```bash
bash scripts/build-pages.sh
python3 -m http.server 8080 --directory site
```

提交 PR 前验证静态构建、手机宽度下的操作、原有课程入口和本地学习记录。AI 后端测试应区分模拟响应和真实调用，避免将密钥写入源码或测试输出。纯文档修改可说明无需运行构建。

## 权利与维护

仓库目前公开，不代表全部代码与第三方资料已获得开源许可。提交内容须为你有权提供的内容；对授权范围有疑问时先与维护者沟通。此指南不替代许可协议。

保持讨论礼貌、围绕可核验的问题，不进行人身攻击、垃圾推广或刷星。

谢谢你的校勘、反馈与测试！
