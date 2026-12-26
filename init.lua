-- Basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.mouse = "a"
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>p", function()
    vim.cmd("edit ~/python/party-house/PROJECT.md")
end, { desc = "Open Party House dashboard" })

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true

-- General
vim.opt.clipboard = "unnamedplus"
vim.opt.wrap = false-- Plugin manager: lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install({
                "python",
                "lua",
                "vim",
                "vimdoc",
            })

            vim.api.nvim_create_autocmd("FileType", {
                pattern = { "python", "lua", "vim", "help" },
                callback = function()
                    vim.treesitter.start()
                end,
            })
        end,
    },
    {
    "mfussenegger/nvim-dap",
    dependencies = {
        "mfussenegger/nvim-dap-python",
    },
    config = function()
        local dap = require("dap")
        local python = vim.fn.getcwd() .. "/.venv/bin/python"

        require("dap-python").setup(python)

        vim.keymap.set("n", "<F5>", dap.continue)
        vim.keymap.set("n", "<F10>", dap.step_over)
        vim.keymap.set("n", "<F11>", dap.step_into)
        vim.keymap.set("n", "<F12>", dap.step_out)

        vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint)
        vim.keymap.set("n", "<leader>B", function()
            dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
        end)
    end,
},
{
    "rcarriga/nvim-dap-ui",
    dependencies = {
        "mfussenegger/nvim-dap",
        "nvim-neotest/nvim-nio",
    },
    config = function()
        local dap = require("dap")
        local dapui = require("dapui")

        dapui.setup()

        dap.listeners.after.event_initialized["dapui_config"] = function()
            dapui.open()
        end

        dap.listeners.before.event_terminated["dapui_config"] = function()
            dapui.close()
        end

        dap.listeners.before.event_exited["dapui_config"] = function()
            dapui.close()
        end

        vim.keymap.set("n", "<leader>du", dapui.toggle,
            { desc = "Toggle debugger UI" })
    end,
},
    {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
    },
    keys = {
        {
            "<leader>e",
            "<cmd>Neotree toggle<cr>",
            desc = "Toggle file explorer",
        },
    },
},
{
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
        size = 15,
        open_mapping = [[<c-\>]],
        direction = "horizontal",
        shade_terminals = true,
        start_in_insert = true,
        persist_size = true,
        close_on_exit = true,
    },
},
{
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    config = function()
        local telescope = require("telescope")
        telescope.setup()

        local builtin = require("telescope.builtin")

        vim.keymap.set("n", "<leader>ff", builtin.find_files,
            { desc = "Find files" })

        vim.keymap.set("n", "<leader>fg", builtin.live_grep,
            { desc = "Search project text" })

        vim.keymap.set("n", "<leader>fb", builtin.buffers,
            { desc = "Find open buffers" })

        vim.keymap.set("n", "<leader>fh", builtin.help_tags,
            { desc = "Search help" })
    end,
},
{
    "lewis6991/gitsigns.nvim",
    opts = {},
},
{
    "tpope/vim-fugitive",
},
    {
    "mfussenegger/nvim-lint",
    config = function()
        require("lint").linters_by_ft = {
            python = { "ruff" },
        }

        vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
            callback = function()
                require("lint").try_lint()
            end,
        })
    end,
},

{
    "stevearc/conform.nvim",
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                python = { "ruff_format" },
            },
        })

        vim.keymap.set("n", "<leader>f", function()
            require("conform").format({ async = true })
        end, { desc = "Format Python file" })
    end,
},
{
    "hrsh7th/nvim-cmp",
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
    },
    config = function()
        local cmp = require("cmp")

        cmp.setup({
            snippet = {
                expand = function(args)
                    require("luasnip").lsp_expand(args.body)
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ["<C-Space>"] = cmp.mapping.complete(),
                ["<CR>"] = cmp.mapping.confirm({ select = true }),
                ["<C-e>"] = cmp.mapping.abort(),
            }),
            sources = cmp.config.sources({
                { name = "nvim_lsp" },
                { name = "luasnip" },
                { name = "path" },
                { name = "buffer" },
            }),
        })
    end,
},
    {
        "folke/tokyonight.nvim",
    },
    {
        "catppuccin/nvim",
        name = "catppuccin", 
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("catppuccin-mocha")
        end,
    },
    {
        "shaunsingh/nord.nvim",
    },
    {
        "Mofiqul/dracula.nvim",
    },
    {
        "rebelot/kanagawa.nvim",
    },
{
    "neovim/nvim-lspconfig",
    config = function()
        vim.lsp.config("pyright", {
            capabilities = require("cmp_nvim_lsp").default_capabilities(),
            settings = {
                python = {
                    pythonPath = vim.fn.getcwd() .. "/.venv/bin/python",
                },
            },
        })

        vim.lsp.enable("pyright")
    end,
},
})
