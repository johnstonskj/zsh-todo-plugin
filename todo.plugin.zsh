# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: todo
# @brief: Provide `todo` alias to show `TODO` comments in files.
# @repository: https://github.com/johnstonskj/zsh-todo-plugin
# @version: 0.1.1
# @license: MIT AND Apache-2.0

############################################################################
# @section Lifecycle
# @description Plugin lifecycle functions.
#

function todo_plugin_init() {
    @zplugins_define_alias todo todo "find . -type f\
        | xargs grep -n 'TODO:'\
        | sed $'1i\\\\\nFILE:LINE:MEMO:COMMENT\n'\
        | sed -r 's/:[ ]+[^T]*/:/'\
        | column -t -s ':'"
}
