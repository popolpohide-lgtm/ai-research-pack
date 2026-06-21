# AI Research Pack

並列マルチエージェント方式で「業務調査」と「技術調査」を行う Claude Code 用パッケージ。

## 中身

| 種別 | 名前 | 役割 |
|---|---|---|
| スキル | `deep-research` | 業務調査（市場・競合・ベンダー比較・法令/税務/労務）→ 出典付き業務レポート |
| スキル | `game-tech-research` | ゲーム/アプリの実装前調査 → 実装タスク分解まで含む技術ブリーフ |
| エージェント | `web-researcher` | 上記スキルから並列起動される読み取り専用リサーチワーカー |

リード（メインのClaude）が問いを分解し、サブクエスチョンごとに `web-researcher` を
**同時並列で起動**して調べ、結果を統合します（オーケストレーター・ワーカー型）。

---

## 取り込み方法（3通り）

### 方法A：スクリプトで一括コピー（最も簡単・オフライン可・他PC向き）

このフォルダを対象PCに置き、中で実行するだけ。`~/.claude/` に直接コピーされます。

- **Windows**: フォルダ内で
  ```
  powershell -ExecutionPolicy Bypass -File .\install.ps1
  ```
- **Mac / Linux / Git Bash**:
  ```
  bash install.sh
  ```

実行後、Claude Code で `/reload-skills` を実行すれば使えます。
USBや共有ドライブでこのフォルダごと配れば、どのPCでも同じ手順で取り込めます。

### 方法B：ローカルをプラグインとして登録（管理・ON/OFFしたい場合）

Claude Code を起動して:
```
/plugin marketplace add <このフォルダの絶対パス>
/plugin install ai-research@ai-research-pack
```
`/plugin` で有効/無効の切り替えや削除ができます。

### 方法C：GitHub経由で配布（複数PC・更新管理向き）

このフォルダを丸ごと GitHub リポジトリに push し、各PCで:
```
/plugin marketplace add <owner>/<repo>
/plugin install ai-research@ai-research-pack
```
更新したら push → 各PCで `/plugin marketplace update ai-research-pack`。
※ プラグイン機能は public beta のため、コマンド名が変わる場合があります。
   うまくいかないときは最新のヘルプ（`/plugin` 単体実行）で確認してください。

---

## 使い方

```
/deep-research 中小企業向けの勤怠管理SaaSを料金と給与連携の観点で3〜5社比較したい
/game-tech-research Three.jsでボクセル地形の無限ワールドの定番手法を実装タスク分解まで調べて
```

出力レポートは作業フォルダの `research/YYYY-MM-DD_*.md` に保存されます。
技術ブリーフは `/plan → /goal` にそのまま渡せます。

---

## 注意点

- **コスト**: 並列起動した数だけクォータ消費が増えます（6体なら約6倍速で消費）。
  重い調査は上位プラン推奨。ワーカーを安価モデルにしたい場合は
  `agents/web-researcher.md` の `model:` を `haiku` に変更してください。
- **Windows**: スキル/エージェントの `.md` は UTF-8（BOMなし）／改行 LF で保存してください。
- `plugin.json` / `marketplace.json` の `author` は自由に書き換え可能です。

## フォルダ構成

```
ai-research-pack/
├── .claude-plugin/
│   ├── plugin.json          # プラグイン本体のマニフェスト
│   └── marketplace.json     # 配布用マーケットプレイス定義
├── skills/
│   ├── deep-research/SKILL.md
│   └── game-tech-research/SKILL.md
├── agents/
│   └── web-researcher.md
├── install.ps1              # Windows 一括インストーラ
├── install.sh              # Mac/Linux/Git Bash 一括インストーラ
└── README.md
```
