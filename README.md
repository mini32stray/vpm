# mini32stray VPM Repository

## StrayBone/StrayAvatar リリース

事前にビルドを行い、配布用パッケージを更新しておく。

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

### 公開

[Releases](https://github.com/mini32stray/vpm/releases) に ZIP をそのまま添付して公開する。
タグは StrayBone が `straybone-v0.1.0`、Exporter 3種が共通で `strex-exporter-v0.2.0` の形式とする。

### indexの更新・公開
公開した ZIP ごとに `docs/index.json` に追記する。

```powershell
.\Tools\AddPackageToVpmIndex.ps1 .\io.github.mini32stray.straybone-x.y.z.zip
.\Tools\AddPackageToVpmIndex.ps1 .\io.github.mini32stray.strex-exporter-x.y.z.zip
.\Tools\AddPackageToVpmIndex.ps1 .\io.github.mini32stray.strex-exporter.vrchat-x.y.z.zip
.\Tools\AddPackageToVpmIndex.ps1 .\io.github.mini32stray.strex-exporter.vrm-x.y.z.zip
```

更新した `docs/index.json` をpushする。
