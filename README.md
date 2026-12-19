# mini32stray VPM Repository

## StrayBone/StrayAvatar リリース

### ビルド・バージョン設定
- `StrayBone` は事前にビルドが必要。
- `packages.json` の内容 (特に**バージョン**) は更新しておく。
  - `path\to\StrayBone\Distribution\StrayBone\packages.json`
  - `path\to\StrayAvatar\editor\StrexExporter\packages.json`
  - `path\to\StrayAvatar\editor\StrexExporter.VRChat\packages.json`
  - `path\to\StrayAvatar\editor\StrexExporter.Vrm\packages.json`

### リリース用zipの作成

PowerShell 7.3 以上が必要。

```powershell
.\Tools\CreateVpmPackageZip.ps1 path\to\StrayBone\Distribution\StrayBone
.\Tools\CreateVpmPackageZip.ps1 path\to\StrayAvatar\editor\StrexExporter
.\Tools\CreateVpmPackageZip.ps1 path\to\StrayAvatar\editor\StrexExporter.VRChat
.\Tools\CreateVpmPackageZip.ps1 path\to\StrayAvatar\editor\StrexExporter.Vrm
```

ZIP ファイルはこのリポジトリ直下に作成される。
バージョンは各 `package.json` の `x.y.z` から自動設定される。


### indexの更新・公開

公開した ZIP ごとに `docs/index.json` に追記する。

```powershell
.\Tools\AddPackageToVpmIndex.ps1 .\io.github.mini32stray.straybone-x.y.z.zip
.\Tools\AddPackageToVpmIndex.ps1 .\io.github.mini32stray.strex-exporter-x.y.z.zip
.\Tools\AddPackageToVpmIndex.ps1 .\io.github.mini32stray.strex-exporter.vrchat-x.y.z.zip
.\Tools\AddPackageToVpmIndex.ps1 .\io.github.mini32stray.strex-exporter.vrm-x.y.z.zip
```

コミットしてローカルでタグを打ち、 **タグだけ** 先にpushする。
```
git commit
git tag straybone-v0.0.0
git push origin straybone-v0.0.0
```

タグ名：
- StrayBone: `straybone-v0.0.0`
- Exporter 3種 (共通): `strex-exporter-v0.0.0`


### zipのRelease

[Releases](https://github.com/mini32stray/vpm/releases) に ZIP をそのまま添付して公開する。

上でpushしたタグを使って公開する。
- Tag: `straybone-v0.0.0`
- Title: `StrayBone v0.1.0`
- 添付ファイル: zipファイルをつける


### ブランチを公開

最後にmainブランチをpushする。
```
git push origin main
```

