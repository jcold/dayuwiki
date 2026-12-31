# 大余 Wiki

个人知识库，站点 https://wiki.dayu.youlog.cn 。内容全部是 Markdown，由 kbwiki 按路径现场渲染，GitHub Action 把仓库同步到 y5 的 `/data/kbwiki/content/`。

写作规则（目录、词条、frontmatter）见根目录 [`AGENTS.md`](../AGENTS.md)。本文只讲怎么发布。

## 日常发布

```bash
git add -A
git commit -m "说明这次改了什么"
git push                    # 推到 master
```

推送后 GitHub Action `deploy` 会把仓库 rsync 到 y5 的 `/data/kbwiki/content/`，完成后发 Telegram 通知。一两分钟后刷新站点即可。改 Markdown 不必重启 kbwiki。

注意：

- **CI 不构建。** 线上内容就是仓库里的 Markdown 和 HTML。
- Action 在 `master` 的任何推送时触发。需要手动重跑时：`gh workflow run deploy -R jcold/dayuwiki`，或在 GitHub 的 Actions 页面点 Run workflow。
- 同步会 `--delete`：服务器上多出来的文件会被删掉。不要在 `/data/kbwiki/content` 里手改。
- `.git`、`.github`、`.DS_Store` 不同步。以 `.` 开头的路径 kbwiki 本来也不对外提供。
- 部署私钥写在 runner 的家目录，不进仓库工作区，避免被 rsync 到站点目录。

本机预览可用 kbwiki 打开本目录。应急同步仍可用：

```bash
make -C /Users/dayu/Coder/everkm/everkm2/kbwiki sync
```

## 检查

```bash
gh run list -R jcold/dayuwiki -L 3                   # 最近几次部署
curl -s -o /dev/null -w '%{http_code}\n' https://wiki.dayu.youlog.cn/
```

未登录时期望 `401`。登录后首页应能打开。

## 不发布的内容

- 仓库是公开的，推到 GitHub 后任何人都能看到，敏感资料不要放进来。
- 站点本身有 HTTP Basic，未登录打不开。

## 部署设施

一般不用动，换服务器或排查时才需要看。

| 项 | 位置 |
|---|---|
| 仓库 | https://github.com/jcold/dayuwiki ，分支 `master` |
| 部署 Action | `.github/workflows/deploy.yml` |
| Action 密钥 | Secret `SSH_PRIVATE_KEY_GITHUB_DEPLOY`，用 `daobox_devops/devops2/scripts` 下的 `make -f github_action_secret_sync.mk update-dayuwiki` 写入（需本机 `GH_TOKEN` 与同名环境变量） |
| 服务器目录 | `root@y5.everkm.cn:/data/kbwiki/content/`，SSH 端口 11022 |
| 站点程序 | y5 上的 kbwiki 容器，内容目录只读挂载，改文件不必重启 |
| nginx 配置 | `daobox_devops/devops2/servers/y5/sites.d/wiki.dayu.youlog.cn.conf`；改完在 `servers/y5` 下执行 `./rsync-this.sh` 再 `./gw_restart.sh` |
| 证书与 DNS | 证书是 `dayu.youlog.cn_ecc`，DNS 为 `wiki.dayu.youlog.cn` CNAME 到 `y5.everkm.com` |
