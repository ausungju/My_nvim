-- Neovim configuration
require("config")

-- 인자없이 실행된 경우 :Lazy 명령 실행
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    -- 명령행 인자가 없고, 버퍼 이름이 없는 경우 (빈 버퍼)
    if vim.fn.argc() == 0 and vim.fn.expand('%') == '' then
      -- 약간의 지연을 두고 실행 (초기화 완료 후)
      vim.defer_fn(function()
        vim.cmd("Lazy")
      end, 100)
    end
  end,
})
