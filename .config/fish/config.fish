# 关掉 fish 自带的欢迎信息
set -g fish_greeting ""

# 只在新开的交互式终端里执行
if status is-interactive
    fastfetch
end

starship init fish | source
