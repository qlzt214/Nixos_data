# NixOS 桌面配置（niri + DankMaterialShell）

NixOS 虚拟机上用的一套桌面：niri 平铺合成器 + DankMaterialShell 桌面壳（amber 主题），
配 kitty 终端、fish + starship 提示符、fcitx5 中文输入。

仓库里就两样东西：

- `config/` —— 就是 `~/.config` 里跟外观有关的部分（niri、DMS、kitty、fish、fastfetch、fcitx5、dconf）
- `OS_config/` —— NixOS 的 flake 配置，负责把上面这些软件和字体装上

## 怎么还原

```bash
sudo cp /etc/nixos/hardware-configuration.nix OS_config/
sudo nixos-rebuild switch --flake ./OS_config#cook

cp -a ~/.config ~/.config.bak-$(date +%F)
cp -a config/. ~/.config/
```

然后注销，用 niri 会话重新登录即可。

壁纸和 fastfetch 的 logo 不在仓库里（壁纸由 DMS 自己管理，logo 路径写死在
`config/fastfetch/config.jsonc`），需要另外拷。

## 注意

- `config/niri/dms/*.kdl` 和 `config/kitty/dank-*.conf` 是 DMS 自动生成的，手改会被覆盖
- 配置里写死了 `/home/wuantk` 和 `Virtual-1 @ 2560x1600`，换机器/换分辨率要改
- `config/niri/config.kdl` 里 DMS 被启动两次（第 18 行和第 190 行是同一个东西），删掉第 18 行更干净
- 浏览器 profile、账号凭据、缓存都没进仓库，规则见 `.gitignore`

个人配置，随便参考。
