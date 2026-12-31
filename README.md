# 大余 Wiki

个人知识库，站点 https://wiki.dayu.youlog.cn 。内容是 Markdown，由 kbwiki 按路径直接渲染。

写作规则见 [`AGENTS.md`](AGENTS.md)。常用提示词见 [`知识库提示词.md`](知识库提示词.md)。

## 目录

- `raw/`：原文归档
- `points/`：知识点
- `wiki/`：主题综合页
- `mine/`：自己的笔记
- `show/`：给客户看的独立 HTML
- `index.md`、`_sidebar.md`：首页和导航

## 预览与发布

本机可用 kbwiki 打开本目录。推到 `master` 后，GitHub Action 会把仓库同步到 y5 的 `/data/kbwiki/content/`。说明见 [`.github/README.md`](.github/README.md)。

不再使用 EverKM Publish，也不再发布到 `dw.youlog.cn`。
