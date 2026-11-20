require('settings')
require('plugins')
require('keymaps')

local function source_files_from_dir(directory)
  for _, name in ipairs(vim.fn.readdir(directory)) do
    local file = directory .. '/' .. name
    if name:match('%.lua$') and vim.fn.filereadable(file) == 1 then
      dofile(file)
    end
  end
end

-- load all additional configs
local lua_config_dir = vim.fn.stdpath('config') .. '/lua'
local config_dirs = { 'plugins' }
for _, dir in pairs(config_dirs) do
  source_files_from_dir(lua_config_dir .. '/' .. dir)
end
