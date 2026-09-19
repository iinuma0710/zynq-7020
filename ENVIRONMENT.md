# 環境構築

## Ubuntu における環境構築
Ubuntu 26.04 上に Vivado をインストールした際の環境構築手順についてまとめる。


## Windows における環境構築
Windows 11 上に Vivado をインストールした際の環境構築手順についてまとめる。
執筆時点での Vivado のバージョンは 2026.1 である。

### Vivado のダウンロード
[AMD 社のダウンロードページ](https://www.amd.com/ja/support/downloads/adaptive-socs-and-fpgas/development-tools/2026-1.html)からインストーラをダウンロードする。

<div align="center">
    <img src="./images/amd_download_website.png" alt="AMD 社ダウンロードページ" title="AMD 社ダウンロードページ" width=450>
</div>

「タイトル」の欄にあるリンクをクリックするとサインインページに飛ぶので、ここでログインまたはユーザ登録を行う。
ユーザ登録を行う場合、「AMD アカウントの作成」を入力して「送信」ボタンを押すと個人情報登録ページへのリンクが記載されたメールが送られてくる。
そのリンクから住所や職業を登録すると、Vivado をダウンロードできるようになる。

<div align="center">
    <img src="./images/amd_create_account.png" alt="AMD アカウントの作成ページ" title="AMD アカウントの作成ページ" width=450>
</div>

### Vivado のインストール
上記でダウンロードした exe ファイルを起動する。
以降の手順は以下の通り。

1. "Next" をクリック

<div align="center">
    <img src="./images/vivado_welcome.png" alt="インストーラの起動" title="インストーラの起動" width=450>
</div>

2. AMD アカウントのユーザ名とパスワードを入力し "Next" をクリック

<div align="center">
    <img src="./images/vivado_authentication.png" alt="アカウント認証" title="アカウント認証" width=450>
</div>

3. "Vitis" を選択して "Next" をクリック  
  "Vitis" を選択すれば Vivado を含む必要なソフトウェアがすべてインストールされる

<div align="center">
    <img src="./images/vivado_select_1.png" alt="インストールするプロダクトの選択" title="インストールするプロダクトの選択" width=450>
</div>

4. "Devices" -> "SoCs" -> "Zynq-7000 All Programable Soc" にもチェックを入れ "Next" をクリック

<div align="center">
    <img src="./images/vivado_select_2.png" alt="インストールするデバイスの選択" title="インストールするデバイスの選択" width=450>
</div>

5. ライセンスに同意して "Next" をクリック

<div align="center">
    <img src="./images/vivado_license_agreement.png" alt="ライセンスの同意" title="ライセンスの同意" width=450>
</div>

6. インストール先のディレクトリを確認し、デフォルトのままで良ければ "Next" をクリック
7. 上記の設定を確認し、"Install" をクリック