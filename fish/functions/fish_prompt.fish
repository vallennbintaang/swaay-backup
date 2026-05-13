function fish_prompt
    set -l user (whoami)
    set -l host (hostname)
    set -l cwd (prompt_pwd)
    set -l last_status $status

    set_color --bold brmagenta
    echo -n "($user@$host)"
    set_color normal
    set_color --bold white
    echo -n "-["
    set_color --bold brcyan
    echo -n "$cwd"
    set_color --bold white
    echo -n "]"
    echo ""

    if test $last_status -eq 0
        set_color --bold brgreen
    else
        set_color --bold brred
    end

    echo -n "└─"
    set_color --bold white
    echo -n "\$ "
    set_color normal
end
