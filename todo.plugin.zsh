# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name todo
# @brief Zsh plugin to provide todo command to list TODO comments in files.
# @repository https://github.com/johnstonskj/zsh-todo-plugin
#

############################################################################
# Aliases
############################################################################

@zplugins_define_alias todo todo "find . -type f | xargs grep -n 'TODO:' | sed $'1i\\\\\nFILE:LINE:MEMO:COMMENT\n' | sed -r 's/:[ ]+[^T]*/:/' | column -t -s ':'"
