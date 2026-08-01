return {
    'nvimdev/lspsaga.nvim',
    dependencies = {
        'nvim-treesitter/nvim-treesitter',
        'nvim-tree/nvim-web-devicons',
    },
    config = function()
        require('lspsaga').setup({
            ui = {
                border = 'rounded',
            },
            hover = {
                max_width = 0.6,
                open_link = 'gx',
            }
        })
    end,
}
