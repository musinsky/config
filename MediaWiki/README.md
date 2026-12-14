<!-- markdownlint-disable MD033 MD041-->
<p align="right">last edit: 2026-12-14</p>
<!-- markdownlint-enable  MD033 MD041-->

## MediaWiki

More info on <https://muke.saske.sk/wiki/MediaWiki>

### webfiles

```plain
sudo curl --output-dir /etc/httpd/conf.d/ --remote-name \
     https://raw.githubusercontent.com/musinsky/config/master/MediaWiki/webfiles.conf
sudo mkdir /opt/webfiles/
sudo curl --output-dir /opt/webfiles/ --remote-name \
     https://raw.githubusercontent.com/musinsky/config/master/MediaWiki/webfiles.css

sudo systemctl restart httpd.service
```
