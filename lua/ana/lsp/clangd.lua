vim.lsp.config( "clangd", {
    cmd = { "clangd",
    "--enable-config",
    "--query-driver=/usr/bin/cc,/usr/bin/c++",
    "--all-scopes-completion=false",
    "--completion-style=bundled",
    "--limit-results=15",
    "--header-insertion=never",
    },
    init_options = {
        fallbackFlags = { "-std=c++17", "-xc++" }
    },
    filetypes = { "c", "cpp" },
    root_markers = { "compile_commands.json", "compile_flags.txt", ".git" },
})
