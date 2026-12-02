{ lib, ... }:

{
  extraConfigLua = lib.mkAfter ''
    vim.filetype.add({
      extension = {
        lp = "lambdapi",
      },
    })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "lambdapi",
      callback = function(args)
        vim.lsp.start({
          name = "lambdapi",
          cmd = {
            "lambdapi",
            "lsp",
          },
          root_dir = vim.fs.root(args.buf, {
            "lambdapi.pkg",
            ".git",
          }) or vim.fn.getcwd(),
        })
      end,
    })
  '';
}
