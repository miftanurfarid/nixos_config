{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;
    
    # Install additional packages needed by plugins
    extraPackages = with pkgs; [
      # Language servers
      pyright                           # Python LSP
      typescript-language-server        # TypeScript/JavaScript LSP
      vscode-langservers-extracted      # HTML/CSS/JSON LSP
      tailwindcss-language-server       # Tailwind CSS LSP
      lua-language-server               # Lua LSP
      texlab                            # LaTeX LSP
      marksman                          # Markdown LSP
      
      # Formatters
      black                             # Python formatter
      isort                             # Python import sorter
      prettier                          # JS/TS/HTML/CSS formatter
      stylua                            # Lua formatter
      
      # Linters
      ruff                              # Python linter (fast)
      eslint                            # JavaScript linter
      
      # Tools
      ripgrep                           # Fast grep (for Telescope)
      fd                                # Fast find (for Telescope)
      nodejs                            # For many plugins
      tree-sitter                       # Syntax highlighting
    ];
    
    plugins = with pkgs.vimPlugins; [
      # === Core ===
      plenary-nvim                      # Required by many plugins
      
      # === UI Enhancement ===
      {
        plugin = tokyonight-nvim;       # Beautiful colorscheme
        type = "lua";
        config = ''
          vim.cmd[[colorscheme tokyonight-night]]
        '';
      }
      lualine-nvim                      # Status line
      nvim-web-devicons                 # Icons
      indent-blankline-nvim             # Indent guides
      nvim-colorizer-lua                # Color highlighter
      
      # === File Navigation ===
      {
        plugin = telescope-nvim;        # Fuzzy finder
        type = "lua";
        config = ''
          local telescope = require('telescope')
          telescope.setup{}
          
          -- Keybindings
          vim.keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<cr>')
          vim.keymap.set('n', '<leader>fg', '<cmd>Telescope live_grep<cr>')
          vim.keymap.set('n', '<leader>fb', '<cmd>Telescope buffers<cr>')
          vim.keymap.set('n', '<leader>fh', '<cmd>Telescope help_tags<cr>')
        '';
      }
      telescope-fzf-native-nvim         # FZF for Telescope
      
      {
        plugin = nvim-tree-lua;         # File explorer
        type = "lua";
        config = ''
          require("nvim-tree").setup()
          vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeToggle<cr>')
        '';
      }
      
      # === LSP (Language Server Protocol) ===
      {
        plugin = nvim-lspconfig;
        type = "lua";
        config = ''
          -- Use new vim.lsp.config API (Neovim 0.11+)
          vim.lsp.config('*', {
            root_markers = { '.git' },
          })
          
          -- Setup language servers
          local servers = {
            'pyright',           -- Python
            'ts_ls',             -- TypeScript/JavaScript
            'html',              -- HTML
            'cssls',             -- CSS
            'jsonls',            -- JSON
            'tailwindcss',       -- Tailwind CSS
            'texlab',            -- LaTeX
            'marksman',          -- Markdown
          }
          
          for _, lsp in ipairs(servers) do
            vim.lsp.enable(lsp)
          end
          
          -- Keybindings
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
          vim.keymap.set('n', 'K', vim.lsp.buf.hover)
          vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename)
          vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action)
        '';
      }
      
      # === Autocompletion ===
      {
        plugin = nvim-cmp;
        type = "lua";
        config = ''
          local cmp = require('cmp')
          cmp.setup({
            snippet = {
              expand = function(args)
                require('luasnip').lsp_expand(args.body)
              end,
            },
            mapping = cmp.mapping.preset.insert({
              ['<C-b>'] = cmp.mapping.scroll_docs(-4),
              ['<C-f>'] = cmp.mapping.scroll_docs(4),
              ['<C-Space>'] = cmp.mapping.complete(),
              ['<C-e>'] = cmp.mapping.abort(),
              ['<CR>'] = cmp.mapping.confirm({ select = true }),
              ['<Tab>'] = cmp.mapping.select_next_item(),
              ['<S-Tab>'] = cmp.mapping.select_prev_item(),
            }),
            sources = cmp.config.sources({
              { name = 'nvim_lsp' },
              { name = 'luasnip' },
              { name = 'path' },
            }, {
              { name = 'buffer' },
            })
          })
        '';
      }
      cmp-nvim-lsp                      # LSP completion source
      cmp-buffer                        # Buffer completion source
      cmp-path                          # Path completion source
      cmp_luasnip                       # Snippet completion source
      
      # === Snippets ===
      luasnip                           # Snippet engine
      friendly-snippets                 # Snippet collection
      
      # === Treesitter (Better Syntax Highlighting) ===
      {
        plugin = nvim-treesitter.withAllGrammars;
        type = "lua";
        config = ''
          -- Use new treesitter setup API
          vim.treesitter.language.register('python', 'python')
          vim.treesitter.language.register('lua', 'lua')
          vim.treesitter.language.register('javascript', 'javascript')
          vim.treesitter.language.register('typescript', 'typescript')
          vim.treesitter.language.register('html', 'html')
          vim.treesitter.language.register('css', 'css')
          vim.treesitter.language.register('json', 'json')
          vim.treesitter.language.register('markdown', 'markdown')
          vim.treesitter.language.register('latex', 'latex')
          
          -- Enable highlighting
          vim.cmd([[syntax enable]])
        '';
      }
      
      # === Git Integration ===
      {
        plugin = gitsigns-nvim;
        type = "lua";
        config = ''
          require('gitsigns').setup()
        '';
      }
      vim-fugitive                      # Git commands
      
      # === Python Specific ===
      vim-python-pep8-indent           # Better Python indentation
      
      # === Web Development ===
      emmet-vim                         # HTML/CSS abbreviations
      {
        plugin = nvim-autopairs;        # Auto close brackets
        type = "lua";
        config = ''
          require('nvim-autopairs').setup{}
        '';
      }
      
      # === Markdown ===
      {
        plugin = markdown-preview-nvim;  # Live markdown preview
        type = "lua";
        config = ''
          vim.g.mkdp_auto_start = 0
          vim.g.mkdp_auto_close = 1
          vim.keymap.set('n', '<leader>mp', '<cmd>MarkdownPreview<cr>')
        '';
      }
      vim-markdown                      # Markdown syntax
      vim-markdown-toc                  # Generate TOC
      
      # === LaTeX ===
      vimtex                            # LaTeX support
      
      # === Comments ===
      {
        plugin = comment-nvim;
        type = "lua";
        config = ''
          require('Comment').setup()
        '';
      }
      
      # === Formatting ===
      {
        plugin = conform-nvim;
        type = "lua";
        config = ''
          require("conform").setup({
            formatters_by_ft = {
              python = { "black", "isort" },
              javascript = { "prettier" },
              typescript = { "prettier" },
              html = { "prettier" },
              css = { "prettier" },
              json = { "prettier" },
              markdown = { "prettier" },
              lua = { "stylua" },
            },
            format_on_save = {
              timeout_ms = 500,
              lsp_fallback = true,
            },
          })
        '';
      }
      
      # === Which-key (Show keybindings) ===
      {
        plugin = which-key-nvim;
        type = "lua";
        config = ''
          require("which-key").setup{}
        '';
      }
    ];
    
    extraConfig = ''
      " Basic settings
      set number relativenumber
      set expandtab
      set shiftwidth=4
      set tabstop=4
      set smartindent
      set ignorecase
      set smartcase
      set incsearch
      set hlsearch
      set scrolloff=8
      set signcolumn=yes
      set updatetime=300
      set mouse=a
      set clipboard=unnamedplus
      set termguicolors
      set cursorline
      
      " Leader key
      let mapleader = " "
      
      " Quick save
      nnoremap <leader>w :w<CR>
      
      " Split navigation
      nnoremap <C-h> <C-w>h
      nnoremap <C-j> <C-w>j
      nnoremap <C-k> <C-w>k
      nnoremap <C-l> <C-w>l
      
      " Buffer navigation
      nnoremap <leader>bn :bnext<CR>
      nnoremap <leader>bp :bprevious<CR>
      nnoremap <leader>bd :bdelete<CR>
      
      " Clear search highlight
      nnoremap <leader>h :nohlsearch<CR>
      
      " LaTeX specific
      let g:vimtex_view_method = 'zathura'
      let g:vimtex_compiler_method = 'latexmk'
      
      " Python specific
      autocmd FileType python setlocal expandtab shiftwidth=4 softtabstop=4
      
      " Web development
      autocmd FileType javascript,typescript,html,css,json setlocal shiftwidth=2 tabstop=2
    '';
  };
}
