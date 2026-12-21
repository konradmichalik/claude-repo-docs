<!--
Template: macOS app (tier S)
Apps carry no Quick start — the screenshot and Configuration do that work.
The screenshot is a required element, not decoration: keep it current.
-->

<div align="center">

<img src="assets/{app}-logo.svg" alt="" width="280">

# {App Name}

{One line: what it does, for whom.}<br>
Learn more at <a href="https://{owner}.github.io/{repo}/">{owner}.github.io/{repo}</a>

<img src="assets/screenshot.jpg" alt="{App Name} screenshot" width="680">

</div>

---

## ✨ Features

- **{Capability}** — {one line}
- **{Capability}** _(opt-in)_ — {one line, and where to enable it}

## 🔥 Installation

[![Homebrew version](https://img.shields.io/endpoint?url=https%3A%2F%2F{owner}.github.io%2Fhomebrew-tap%2Fbadges%2F{app}-version.json&style=flat-square&logo=homebrew)](https://github.com/{owner}/homebrew-tap)
[![Homebrew downloads](https://img.shields.io/endpoint?url=https%3A%2F%2F{owner}.github.io%2Fhomebrew-tap%2Fbadges%2F{app}-downloads.json&style=flat-square&logo=homebrew)](https://github.com/{owner}/homebrew-tap)

```bash
brew install {owner}/tap/{app}
```

> [!NOTE]
> {Anything unusual about installing from a third-party tap, notarisation, or
> first-launch security prompts.}

### Update

```bash
brew update && brew upgrade {app}
```

## ⚙️ Configuration

{Where settings live and what has to be done on first launch.}

| Service | Token | Required scope |
| ------- | ----- | -------------- |
| {Service} | [{Token type}]({url}) | `{scope}` |

> [!NOTE]
> {Where credentials are stored and what leaves the machine. Users ask; answer
> it before they have to.}

## 🐛 Troubleshooting

<!-- Known rough edges. Delete if none — an empty section reads as neglect. -->

## 🧑‍💻 Contributing

Please have a look at [`CONTRIBUTING.md`](CONTRIBUTING.md).

## 💎 Credits

{Assets, sounds, icons, libraries with attribution requirements.}

## ⭐ License

<!-- Replace {license}. Do not inherit this template's licence by accident. -->

This project is licensed under [{license}](LICENSE).
