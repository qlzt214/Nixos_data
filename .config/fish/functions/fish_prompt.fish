function fish_prompt --description 'amber powerline prompt'
    set -l amber f5b60a
    set -l dark  1b1b1b
    set -l gray  2e2e2e
    set -l dim   c9c9c9
    set -l icon  

    # 左圆角 + 图标 + 用户名
    set_color -b $dark $amber
    printf ''
    set_color -b $amber $dark --bold
    printf ' %s %s ' $icon $USER

    # 箭头 → 路径
    set_color -b $amber $gray
    printf ''
    set_color -b $gray $dark
    printf ' %s ' (prompt_pwd)

    # 箭头 → 时间
    set_color -b $gray $dark
    printf ''
    set_color -b $dark $dim
    printf '  %s ' (date +%H:%M)

    set_color normal
    printf '\n'
    set_color $amber --bold
    printf '❯ '
    set_color normal
end
