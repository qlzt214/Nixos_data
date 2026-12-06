# NixOS 桌面配置（niri + DankMaterialShell）
## 说明

我目前在 NixOS 虚拟机上用的一套桌面：niri 平铺合成器 + DankMaterialShell 桌面壳（amber 主题），配 kitty 终端、fish + starship 提示符、fcitx5 中文输入。
仓库里就两样东西：

- `config/` —— 主要跟外观有关的部分（niri、DMS、kitty、fish、fastfetch、fcitx5、dconf）
- `OS_config/` —— NixOS 的系统配置文件

## 使用
- **git clone https://github.com/qlzt214/NixOS_data**
### 系统配置
先装好**flake**后把 **/etc/nixos/** 下的configuration.nix和flake.nix替换为仓库的OS_config下的这两个配置文件，
然后构建 : sudo nixos-rebuild switch --flake /etc/nixos#cook
 
### 样式配置
- **mv config .config**
- **cp -a .config ~/**

## 效果
![图片加载失败](./screenshot/one.png)
![图片加载失败](./screenshot/two.png)