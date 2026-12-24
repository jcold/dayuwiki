---
id: 1798123310000
title: 大余 Wiki 写作规则
draft: true
created_at: 2026-12-24T22:41:49+08:00
updated_at: 2026-12-25T07:53:28+08:00
---

# 大余 Wiki 写作规则

这是一个由 AI 智能体协助维护的个人知识库。所有内容都是 Markdown，用 Everkm Publish 导出为 HTML 发布。本文件规定智能体如何收资料、写词条和维护链接。

## 目录

- 根目录下一级文件夹是**专题**，例如 `漫剧/`。专题首页与文件夹同名：`漫剧/漫剧.md`。
- `__素材/{专题}/` 放原始资料（网页摘录、搜索结果、对话记录）。`__` 前缀目录不会被 everkm 收录，不会发布。不要改成单下划线。
- `__show/` 放给客户看的独立 HTML 页面，文件名用英文。everkm 不收录，`make export` 后原样复制到 `__everkm/dist/show/`，访问地址 `https://dw.youlog.cn/show/{文件名}`。页面不在站点导航里出现。
- `HOME.md` 是站点首页，列出全部专题。`_nav.md` 是导航。
- 本文件带 `draft: true`，不会出现在站点列表里，不要删掉这一项。
- `__everkm/` 是发布配置。`__everkm/theme/`、`__everkm/cache/`、`__everkm/dist/` 不入库。

## 新增专题

1. 建 `{专题}/{专题}.md` 作为专题首页，frontmatter 写 `slug: index`，导出为 `/{url_slug}/index.html`。
2. 在 `__everkm/everkm.yaml` 的 `folders` 里加 `/{专题}/`，配拼音或英文 `url_slug` 和面包屑；在 `header_nav` 的「专题」下加一项。
3. 在 `HOME.md` 的专题列表加一行。

## 收资料与写词条

- 先把原始资料存进 `__素材/{专题}/`，文件名用 `YYYY-MM-DD-主题.md`，保留来源链接和抓取日期。
- 词条只写素材里有出处的事实。星数、版本号、价格这类会变的数字写明「截至某日」。
- 一个词条讲一件事。同一事物已有词条时更新它，不要另起一篇。
- 词条之间用 `[[词条名]]` 双链。新建词条后，回到专题首页补上链接。
- 外部项目写完整链接，不要只写仓库名。
- 个人判断与事实分开写，判断放在「怎么选」「我的看法」这类小节。

## Frontmatter

```yaml
---
id: 1798123310123        # 毫秒时间戳，新建时生成一次，之后不改
title: 词条标题
created_at: 2026-12-24T22:41:49+08:00
updated_at: 2026-12-24T22:58:19+08:00
---
```

时间用 `date "+%Y-%m-%dT%H:%M:%S%z"` 取当前时间，时区写成 `+08:00`。修改词条时只更新 `updated_at`。

## 预览与发布

```bash
make serve    # 本地预览
make export   # 导出 HTML 到 __everkm/dist
```

站点地址 https://dw.youlog.cn 。CI 不构建：本机 `make export` 后把 `__everkm/dist` 一起提交，推到 `master` 后 GitHub Action 把它 rsync 到 y5 的 `/data/www/dayu-wiki/`。完整步骤见 `.github/README.md`。
