return {
  {
    'kristijanhusak/vim-dadbod-ui',
    dependencies = {
      { 'tpope/vim-dadbod',                     lazy = true },
      { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql' }, lazy = true }, -- Optional
    },
    cmd = {
      'DBUI',
      'DBUIToggle',
      'DBUIAddConnection',
      'DBUIFindBuffer',
    },
    init = function()
      -- Your DBUI configuration
      vim.g.db_ui_use_nerd_fonts = 1
    end,
  },
  { "kristijanhusak/vim-dadbod-completion", event = "VeryLazy" },
  -- Database
  {
    "tpope/vim-dadbod",
    lazy = true,
    dependencies = {
      "kristijanhusak/vim-dadbod-ui",
      "kristijanhusak/vim-dadbod-completion",
    },
    event = "VeryLazy",
    config = function()
      -- Database connections
      vim.g.dbs = {
        qual_local_db1 = 'postgres://postgres:postgres@localhost:5432/db1',
        qual_local_db2 = 'postgres://postgres:postgres@localhost:5432/db2',
        qual_local_db3 = 'postgres://postgres:postgres@localhost:5432/db3',

        qual_dev_db1 = 'postgres://postgres:Ivex]US1J7s3IJ7-jkjY${U$1-kGb0SQ@poi-quality-analytics-nprod-h8whzv.cluster-cts1jcjzuuep.us-east-1.rds.amazonaws.com:5432/db1_dev',
        qual_dev_db2 = 'postgres://postgres:Ivex]US1J7s3IJ7-jkjY${U$1-kGb0SQ@poi-quality-analytics-nprod-h8whzv.cluster-cts1jcjzuuep.us-east-1.rds.amazonaws.com:5432/db2_dev',
        qual_dev_db3 = 'postgres://postgres:Ivex]US1J7s3IJ7-jkjY${U$1-kGb0SQ@poi-quality-analytics-nprod-h8whzv.cluster-cts1jcjzuuep.us-east-1.rds.amazonaws.com:5432/db3_dev',

        doc_local_qar= 'postgres://postgres:postgres@localhost:5432/qar',




        -- duckdb_memory = 'duckdb:',
        -- duckdb_file = 'duckdb:///home/sspaeti/Documents/sandbox/duckdbs/default-nvim.duckdb',
      }
    end,
  },
}


