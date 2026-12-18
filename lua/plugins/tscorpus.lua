return {
    -- Local dev checkout (not published yet). Its parsers (tscorpus, tssexp, cst) are
    -- registered in plugins/treesitter.lua.
    dir = "/home/lillis/projects/tscorpus.nvim",
    config = function()
        require("tscorpus").setup({
            -- Dev mode in tree-sitter checkouts: parse fixture inputs with the test suite's
            -- own builds (target/scratch), highlighted with the fixtures' own queries.
            dev = { roots = { "/home/lillis/projects/tree-sitter*" } },
        })
    end,
}
