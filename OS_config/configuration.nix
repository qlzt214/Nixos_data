# =============================================================================
# NixOS 系统配置（flake 模块）
#
# 由 flake.nix 的 modules 列表引入，所以函数参数里需要 inputs。
# 若改回非 flake 用法：删掉 inputs 参数和整个 let 块，
# 并把 systemPackages 里带 _lock / _Pkgs 后缀的包换成 nixpkgs 中的同名包。
# =============================================================================
{ config, lib, pkgs, inputs, ... }:

let

 # -------------------处理一些下载问题----------------------
 
 # 大部分软件用这个(开源自由软件)
 lockPkgs = input: input.legacyPackages.${pkgs.stdenv.hostPlatform.system};

 
 # 需要放开许可时用(自己实例化，并继承主 nixpkgs 的配置)
  lockPkgsUnfree = input: import input.outPath {
    system = pkgs.stdenv.hostPlatform.system;
    config = config.nixpkgs.config;
  };

 # ----------------------------------------------------------


  # 各 input 固定版本对应的包集合（pkgs.system 为当前系统架构）
  btop_lock = lockPkgs inputs.btop_lock;
  dms_lock = lockPkgs inputs.dms_lock;
  quickshell_lock = lockPkgs inputs.quickshell_lock;
  niri_lock = lockPkgs inputs.niri_lock;
  kitty_lock = lockPkgs inputs.kitty_lock;
  festfetch_lock = lockPkgs inputs.festfetch_lock;
  fish_lock = lockPkgs inputs.fish_lock;
  git_lock = lockPkgs inputs.git_lock;
  starship_lock = lockPkgs inputs.starship_lock;
  fcitx5-chinese-addons_lock = lockPkgs inputs.fcitx5-chinese-addons_lock;
  edge_lock =  lockPkgsUnfree inputs.edge_lock; 
in
{
  imports = [
    ./hardware-configuration.nix
  ];

  # ==================== 启动 ====================
  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
    useOSProber = true;
  };

  # ==================== 网络 ====================
  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
    nameservers = [ "223.5.5.5" "1.1.1.1" ];
  };

  # ==================== 时区与语言 ====================
  time.timeZone = "Asia/Shanghai";

  i18n = {
    defaultLocale = "zh_CN.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "zh_CN.UTF-8";
      LC_IDENTIFICATION = "zh_CN.UTF-8";
      LC_MEASUREMENT = "zh_CN.UTF-8";
      LC_MONETARY = "zh_CN.UTF-8";
      LC_NAME = "zh_CN.UTF-8";
      LC_NUMERIC = "zh_CN.UTF-8";
      LC_PAPER = "zh_CN.UTF-8";
      LC_TELEPHONE = "zh_CN.UTF-8";
      LC_TIME = "zh_CN.UTF-8";
    };

    # 中文输入法
    inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        waylandFrontend = true;
        addons = [
           fcitx5-chinese-addons_lock.fcitx5-chinese-addons     # 关于中文“拼音”的插件
           pkgs.fcitx5-pinyin-zhwiki      # 简体维基词库，补词/降繁体候选，效果最明显
           pkgs.fcitx5-pinyin-moegirl     # 网络词/二次元词更多
#           pkgs.mellow
#           pkgs.fcitx5-material-color
 #          pkgs.fcitx5-rose-pine
  #         pkgs.fcitx5-nord
        ];
      };
    };
  };

  # ==================== 桌面环境 ====================
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;

    xserver.xkb = {
      layout = "cn";
      variant = "";
    };

    printing.enable = true;

    # 声音统一走 PipeWire
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    # SSH
    openssh = {
      enable = true;
      openFirewall = true;
    };
  };

  security = {
    rtkit.enable = true;
    polkit.enable = true;
  };

  # ==================== 用户 ====================
  users.users.wuantk = {
    isNormalUser = true;
    description = "Wuantk";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };

  # ==================== 程序 ====================
  programs = {
    firefox.enable = true;
    fish.enable = true; # 让 fish 进入 /etc/shells
    niri.enable = true;
  };

  environment = {
    systemPackages = with pkgs; [
      fuzzel
      xwayland-satellite
      waybar
      mako
      swaylock
      brightnessctl
      playerctl

      # 以下为各 input 固定版本的包
      fish_lock.fish
      festfetch_lock.fastfetch
      kitty_lock.kitty
      btop_lock.btop
      niri_lock.niri
      dms_lock.dms-shell
      quickshell_lock.quickshell
      git_lock.git
      starship_lock.starship
      edge_lock.microsoft-edge

      # fcitx5_lock.fcitx5
      # fcitx5-chinese-addons_lock.fcitx5-chinese-addons
    ];

    sessionVariables = {
      QT_IM_MODULE = "fcitx";          # Qt5 / 部分 Electron（XWayland）
      QT_IM_MODULES = "wayland;fcitx"; # Qt 6.7+，优先原生 text-input-v3
    };
  };
  
    programs.starship.enable = true;

  # ==================== 字体 ====================
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # ==================== Nix下载镜像 ====================
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];

    substituters = [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://mirror.sjtu.edu.cn/nix-channels/store"
      "https://mirrors.ustc.edu.cn/nix-channels/store"
      "https://cache.nixos.org"
    ];
  #    inputs.nixpkgs.url = "https://mirrors.ustc.edu.cn/nix-channels/nixpkgs-unstable/nixexprs.tar.xz";
    
    # 国内链路抖动时别一超时就整个失败
    connect-timeout = 20;
    download-attempts = 5;

    # 某个镜像挂了就退回本地构建，而不是直接报错（默认就是 true，写出来更明确）
    fallback = true;
  };

  # ==================== VMware 共享文件夹(虚拟机上可以把下面的注释给取消掉) ====================
 # fileSystems."/mnt/hgfs" = {
  #  device = ".host:/";
  #  fsType = "fuse./run/current-system/sw/bin/vmhgfs-fuse";
  #  options = [
 #     "allow_other"
  #    "auto_unmount"
 #     "uid=wuantk"     # home名称
  #    "gid=100"
 #     "nofail"
 #   ];
#  };

  virtualisation.vmware.guest.enable = true; # 提供 vmtoolsd + vmhgfs-fuse

  # ==================== 系统版本 ====================
  # 首次安装时的版本，升级系统也不要改
  system.stateVersion = "26.05";
}
