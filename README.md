# ponkore/scoop-bucket

[syake](https://github.com/ponkore/syake-editor)（ターミナルで動く、軽い emacs 風のテキストエディタ）を [Scoop](https://scoop.sh/) でインストールするための bucket です。Windows（x64）で使えます。

```powershell
scoop bucket add ponkore https://github.com/ponkore/scoop-bucket
scoop install ponkore/syake
```

更新するときは、保存してから次を実行します。

```powershell
syake kill-all      # 動いていると更新できないので、先に止めます
scoop update syake
```

manifest は syake の [Release](https://github.com/ponkore/syake-editor/releases) の書庫を指しているだけです。新しい版は、ワークフローが 1 日 1 回調べ、インストールして起動することを確かめてから反映します。
