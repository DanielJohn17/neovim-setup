-- Debugger keymaps live under <leader>d in LazyVim's dap extras.
-- This rewrites every debugger key to use the <leader>h prefix instead.
local prefix = "<leader>d"

local function retarget_dap_keys(_, keys)
  local ret = {}
  for _, key in ipairs(keys) do
    key = type(key) == "string" and { key } or vim.deepcopy(key)
    local lhs = key[1]
    if type(lhs) == "string" and lhs:sub(1, #prefix) == prefix then
      key[1] = "<leader>h" .. lhs:sub(#prefix + 1)
    end
    ret[#ret + 1] = key
  end
  return ret
end

return {
  { "mfussenegger/nvim-dap", keys = retarget_dap_keys },
  { "rcarriga/nvim-dap-ui", keys = retarget_dap_keys },
  { "mfussenegger/nvim-dap-python", optional = true, keys = retarget_dap_keys },

  -- label the new prefix as a group in which-key
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { mode = { "n", "x" }, { "<leader>h", group = "debug" } },
        { mode = { "n", "x" }, { "<leader>hp", group = "profiler" } },
      },
    },
  },
}
