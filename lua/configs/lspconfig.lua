require("nvchad.configs.lspconfig").defaults()

local servers = { "html" }
vim.lsp.enable(servers)

local mason_lspconfig = require("mason-lspconfig")
mason_lspconfig.setup {
  ensure_installed = {
    "gopls",
    "dockerls",
    "marksman",
    "pyright",
    "kotlin_language_server",
    "omnisharp",
    "html",
  },
}

-- Configure gopls
vim.lsp.config.gopls = {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork", "gotmpl" },
  root_markers = { "go.work", "go.mod", ".git" },
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        shadow = true,
      },
      staticcheck = true,
    },
    kotlin = {
      -- Add any specific Kotlin LSP settings here if needed
    }
  },
}

-- Configure terraformls
vim.lsp.config.terraformls = {
  cmd = { "terraform-ls", "serve" },
  filetypes = { "terraform", "terraform-vars" },
  root_markers = { ".terraform", ".git" },
}

local on_attach = require("nvchad.configs.lspconfig").on_attach
local capabilities = require("nvchad.configs.lspconfig").capabilities
local data_path = vim.fn.stdpath("data")

-- Configure omnisharp
vim.lsp.config.omnisharp = {
  cmd = { "dotnet", data_path .. "/mason/packages/omnisharp/libexec/OmniSharp.dll" },
  filetypes = { "cs", "vb" },
  root_markers = { "*.sln", "*.csproj", "omnisharp.json", "function.json" },
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    FormattingOptions = {
      --         -- Enables support for reading code style, naming convention and analyzer
      --         -- settings from .editorconfig.
      EnableEditorConfigSupport = true,
      --         -- Specifies whether 'using' directives should be grouped and sorted during
      --         -- document formatting.
      OrganizeImports = true,
    },
    MsBuild = {
      --         -- If true, MSBuild project system will only load projects for files that
      --         -- were opened in the editor. This setting is useful for big C# codebases
      --         -- and allows for faster initialization of code navigation features only
      --         -- for projects that are relevant to code that is being edited. With this
      --         -- setting enabled OmniSharp may load fewer projects and may thus display
      --         -- incomplete reference lists for symbols.
      LoadProjectsOnDemand = nil,
    },
    RoslynExtensionsOptions = {
      --         -- Enables support for roslyn analyzers, code fixes and rulesets.
      EnableAnalyzersSupport = true,
      --         -- Enables support for showing unimported types and unimported extension
      --         -- methods in completion lists. When committed, the appropriate using
      --         -- directive will be added at the top of the current file. This option can
      --         -- have a negative impact on initial completion responsiveness,
      --         -- particularly for the first few completion sessions after opening a
      --         -- solution.
      EnableImportCompletion = true,
      --         -- Only run analyzers against open files when 'enableRoslynAnalyzers' is
      --         -- true
      AnalyzeOpenDocumentsOnly = nil,
    },
    Sdk = {
      --         -- Specifies whether to include preview versions of the .NET SDK when
      --         -- determining which version to use for project loading.
      IncludePrereleases = true,
    },
  },
}

-- Enable the configured LSP servers
vim.lsp.enable({ "gopls", "terraformls", "omnisharp" })

