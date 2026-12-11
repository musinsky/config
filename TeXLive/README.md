<!-- markdownlint-disable MD033 MD041-->
<p align="right">last edit: 2026-12-12</p>
<!-- markdownlint-enable  MD033 MD041-->

## TeX Live

More info on <https://muke.saske.sk/wiki/TeXLive>

```plain
curl -O https://raw.githubusercontent.com/musinsky/config/master/TeXLive/texlive.profile
# ./install-tl --profile=texlive.profile
```

```plain
curl -o "$HOME/.latexmkrc" https://raw.githubusercontent.com/musinsky/config/master/TeXLive/latexmkrc
```

### PSCyr fonts installation

```plain
# installation recommended as admin user
curl https://raw.githubusercontent.com/musinsky/config/master/TeXLive/PSCyr/PSCyr.install.sh | bash
```
