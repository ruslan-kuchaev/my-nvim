return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons",
        "antosha417/nvim-lsp-file-operations",
        "folke/snacks.nvim"
    },
    lazy = false, -- Загружать сразу при старте
    config = function()
        require("neo-tree").setup({
            close_if_last_window = true, -- Закрыть Neo-tree если это последнее окно
            popup_border_style = "rounded",
            enable_git_status = true,
            enable_diagnostics = true,
            filesystem = {
                filtered_items = {
                    visible = true, -- Показывать скрытые файлы по умолчанию
                    hide_dotfiles = true,
                    hide_gitignored = true,
                },
                follow_current_file = {
                    enabled = true, -- Следовать за текущим файлом
                },
            },
            window = {
                mappings = {
                    ["<space>"] = "none", -- Отключить стандартное пространство
                },
            },
        })
    end,
}
