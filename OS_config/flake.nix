{
  description = "NixOS configuration for cook";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";   # 全局的包下载路径
    btop_lock.url = "github:NixOS/nixpkgs/076e8c6678d8c54204abcb4b1b14c366835a58bb";      	  # 变量名为nixpkgs-<定义>语法 : github:NixOS/nixpkgs/<这里加对应软件，对应版本的哈希值>					
    dms_lock.url = "github:NixOS/nixpkgs/8EDC0c72E3a38FAF5434E40d1f19431125FE4B30";      	  # dms-shell,一个合成器桌面外壳 (1.6.3)
    quickshell_lock.url = "github:NixOS/nixpkgs/55ba7f49ef2962b42cbd126522b7df5f95037679";        	  # Quickshell桌面壳工具包 (0.3.1)
    niri_lock.url = "github:NixOS/nixpkgs/a322c65bf7233456788a9ebf03bc067db7dc090a";           	  # Niri (26.04)
    kitty_lock.url = "github:NixOS/nixpkgs/8EDC0c72E3a38FAF5434E40d1f19431125FE4B30";          	  # kitty终端模拟器 (0.49.2)
    festfetch_lock.url = "github:NixOS/nixpkgs/8EDC0c72E3a38FAF5434E40d1f19431125FE4B30";         	  # festfetch,终端电脑信息显示工具 (2.69.0)
    fish_lock.url = "github:NixOS/nixpkgs/55ba7f49ef2962b42cbd126522b7df5f95037679";                      # fish,终端交互外壳 (4.9.3)
    fcitx5_lock.url = "github:NixOS/nixpkgs/55ba7f49ef2962b42cbd126522b7df5f95037679";                    # fcitx5,中文输入法 (5.1.23)
    fcitx5-chinese-addons_lock.url = "github:NixOS/nixpkgs/b5f6e3881acf8ca8a35b8cdb8d4021e5bd469a4e";     # fcitx5-chinese-addons,中文输入法词库 (5.1.3)
    git_lock.url = "github:NixOS/nixpkgs/8EDC0c72E3a38FAF5434E40d1f19431125FE4B30";     		          # Git,版本控制工具  (2.55.0)
    starship_lock.url = "github:NixOS/nixpkgs/55ba7f49ef2962b42cbd126522b7df5f95037679";                  # starship,一个简约、极快且极度可定制的提示 (1.126)
    edge_lock.url = "github:NixOS/nixpkgs/c27cdad491a991b11ed731760aa2ef8db0cb0410";                      # Edge浏览器 (150.0.4078.105)
};

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations.cook = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix     # 关联同一目录下的configuration配置文件
      ];
    };
  };
}
