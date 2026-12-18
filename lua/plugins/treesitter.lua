return {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    config = function()
        vim.api.nvim_create_autocmd('FileType', {
            callback = function()
                pcall(vim.treesitter.start)
            end,
        })

        vim.filetype.add({ extension = { tsg = "grammar_dsl" } })

        vim.api.nvim_create_autocmd('User', {
            pattern = 'TSUpdate',
            callback = function()
                local parsers = require('nvim-treesitter.parsers')
                parsers.grammar_dsl = {
                    install_info = {
                        path = '/home/lillis/projects/grammars/tree-sitter-grammar-dsl',
                        queries = 'queries',
                    },
                }
                -- Corpus test files, used by tscorpus.nvim. The local paths symlink their
                -- queries, so query edits apply without reinstalling.
                parsers.tscorpus = {
                    install_info = {
                        path = '/home/lillis/projects/grammars/tree-sitter-tscorpus',
                        queries = 'queries',
                    },
                }
                parsers.tssexp = {
                    install_info = {
                        path = '/home/lillis/projects/grammars/tree-sitter-tssexp',
                        queries = 'queries',
                    },
                }
                parsers.cst = {
                    install_info = {
                        url = 'https://github.com/tree-sitter-grammars/tree-sitter-cst',
                        -- Pinned: without a revision nvim-treesitter fetches the `main`
                        -- branch, and this repo only has `master`.
                        revision = 'd58f8a6a4fb60789fab750e86b1976cffc1528e1',
                        queries = 'queries',
                    },
                }
            end,
        })
    end,
}
