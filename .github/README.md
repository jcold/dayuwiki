# 大余 Wiki

按专题整理的个人知识库，站点 https://dw.youlog.cn 。内容全部是 Markdown，用 Everkm Publish 导出成静态 HTML，由 GitHub Action 同步到 y5 服务器。

写作规则（目录、词条、frontmatter）见根目录 [`AGENTS.md`](../AGENTS.md)。本文只讲怎么发布。

## 准备

- `everkm-publish` 在 `~/.local/bin/everkm-publish`。换路径时用 `make export EVERKM=/path/to/everkm-publish`。
- 主题 `youlog` 放在 `__everkm/theme/youlog/`，不入库。新机器上从同级站点复制一份：

  ```bash
  mkdir -p __everkm/theme
  cp -R ../dayu-sh/__everkm/theme/youlog __everkm/theme/
  ```

## 日常发布

```bash
make serve                  # 本地预览，确认页面和链接
make export                 # 导出到 __everkm/dist，有 ERROR 先修掉
git add -A
git commit -m "说明这次改了什么"
git push                    # 推到 master
```

推送后 GitHub Action `deploy` 会把 `__everkm/dist/` rsync 到 y5 的 `/data/www/dayu-wiki/`，完成后发 Telegram 通知。一两分钟后刷新站点即可。

注意：

- **CI 不构建。** 线上内容就是提交里的 `__everkm/dist`。只改 Markdown、忘了 `make export`，推送后网站不会变。
- Action 只在 `__everkm/dist/**` 或 workflow 文件变化时触发。只改 README、`AGENTS.md`、`__素材/` 不会部署。
- 需要手动重跑时：`gh workflow run deploy -R jcold/dayuwiki`，或在 GitHub 的 Actions 页面点 Run workflow。

## 检查

```bash
~/.local/bin/everkm-publish lint .                   # frontmatter 与双链检查
gh run list -R jcold/dayuwiki -L 3                   # 最近几次部署
curl -s -o /dev/null -w '%{http_code}\n' https://dw.youlog.cn/
```

## 不发布的内容

- `__素材/`：`__` 开头的目录 everkm 不收录，网站上看不到。但仓库是公开的，推到 GitHub 后任何人都能看到，敏感资料不要放进来。
- `AGENTS.md`：带 `draft: true`，不进站点列表。
- `.github/`：`.` 开头的目录不收录。

## 部署设施

一般不用动，换服务器或排查时才需要看。

| 项 | 位置 |
|---|---|
| 仓库 | https://github.com/jcold/dayuwiki ，分支 `master` |
| 部署 Action | `.github/workflows/deploy.yml` |
| Action 密钥 | Secret `SSH_PRIVATE_KEY_GITHUB_DEPLOY`，用 `daobox_devops/devops2/scripts` 下的 `make -f github_action_secret_sync.mk update-dayuwiki` 写入（需本机 `GH_TOKEN` 与同名环境变量） |
| 服务器目录 | `root@y5.everkm.cn:/data/www/dayu-wiki/`，SSH 端口 11022 |
| nginx 配置 | `daobox_devops/devops2/servers/y5/sites.d/dw.youlog.cn.conf`；改完在 `servers/y5` 下执行 `./rsync-this.sh` 再 `./gw_restart.sh` |
| 证书与 DNS | 证书是 `*.youlog.cn` 通配符，DNS 有 `*.youlog.cn` 通配解析，都不用单独配 |
