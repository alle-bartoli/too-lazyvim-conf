-- ~/.config/nvim/lua/plugins/colorscheme.lua

-- See https://www.lazyvim.org/plugins/colorscheme

local DEFAULT_COLORSCHEME = "catppuccin-mocha"
local COLORSCHEME_FILE = vim.fn.stdpath("config") .. "/.colorscheme"
local FAVORITE_COLORSCHEMES = {
   "solarized-osaka",
   "flow",
   "lackluster",
   "catppuccin-mocha",
   "kanagawa",
   "monokai-pro",
   "angelic",
   "rose-pine",
   "habamax",
}

--- Select the colorscheme used for this session.
---
--- Priority order:
--- 1. The last manually selected scheme persisted in `COLORSCHEME_FILE`.
--- 2. The `NVIM_COLORSCHEME` environment override.
--- 3. `DEFAULT_COLORSCHEME` during daytime.
--- 4. A random favorite at night.
---
---@return string colorscheme The name passed to `:colorscheme`.
local function pick_colorscheme()
   local file = io.open(COLORSCHEME_FILE, "r")
   if file then
      local saved = file:read("*l")
      file:close()
      if saved and #saved > 0 then
         return saved
      end
   end

   local env = os.getenv("NVIM_COLORSCHEME")
   if env and #env > 0 then
      return env
   end

   local hour = tonumber(os.date("%H")) or 12
   if hour >= 6 and hour < 18 then
      return DEFAULT_COLORSCHEME
   end

   math.randomseed(os.time())
   return FAVORITE_COLORSCHEMES[math.random(#FAVORITE_COLORSCHEMES)]
end

local SELECTED_COLORSCHEME = pick_colorscheme()

local function is_selected_colorscheme(names)
   return vim.tbl_contains(names, SELECTED_COLORSCHEME)
end

return {
   {
      "craftzdog/solarized-osaka.nvim",
      lazy = not is_selected_colorscheme({ "solarized-osaka" }),
      priority = 1000,
      opts = function()
         return {
            transparent = true, -- Keep the background transparent.
            styles = {
               sidebars = "transparent",
               floats = "transparent",
            },
         }
      end,
   },

   -- flow.nvim: https://github.com/0xstepit/flow.nvim
   {
      "0xstepit/flow.nvim",
      lazy = not is_selected_colorscheme({ "flow" }),
      priority = 1000,
      tag = "v2.0.1",
      opts = {
         theme = {
            contrast = "high", -- "default" | "high"
            transparent = true, -- true | false
         },
         colors = {
            fluo = "cyan", -- "pink" | "cyan" | "yellow" | "orange" | "green"
            custom = {
               saturation = "70", -- "" | string representing an integer between 0 and 100
            },
         },
      },
   },

   -- lackluster
   {
      "slugbyte/lackluster.nvim",
      lazy = not is_selected_colorscheme({ "lackluster" }),
      priority = 1000,
      config = function()
         local lackluster = require("lackluster")
         local color = lackluster.color -- blue, green, red, orange, black, lack, luster, gray1-9

         lackluster.setup({
            disable_plugin = {
               cmp = true, -- Using blink.cmp, not nvim-cmp
               telescope = true, -- NOT using telescope
            },
            tweak_syntax = {
               string = "#a1d1ed",
               string_escape = color.yellow,
               comment = color.lack,
               builtin = color.yellow, -- builtin modules and functions.
               type = "#e5a8ff",
               keyword = "#764279",
               keyword_return = "#ffea70",
               keyword_exception = color.orange,
            },
            tweak_background = {
               normal = "none", -- transparent
               menu = color.gray3,
            },
         })

         -- Setup nvim-web-devicons
         require("nvim-web-devicons").setup({
            color_icons = false,
            override = {
               ["default_icon"] = {
                  color = color.gray4,
                  name = "Default",
               },
            },
         })
      end,
   },

   -- catppuccin
   {
      "catppuccin/nvim",
      name = "catppuccin",
      lazy = not is_selected_colorscheme({ "catppuccin", "catppuccin-mocha" }),
      priority = 1000,
      opts = {
         transparent_background = true, -- disables setting the background color.
         float = {
            transparent = true, -- transparent floating windows (v2.0+)
         },
         custom_highlights = function(colors)
            return {
               NeoTreeEndOfBuffer = { bg = "NONE" },
            }
         end,
         default_integrations = true,
         integrations = {
            cmp = true,
            gitsigns = true,
            nvimtree = true,
            treesitter = true,
            notify = true,
            neotree = true,
            snacks = { enabled = true },
            mini = {
               enabled = true,
               indentscope_color = "",
            },
         },
      },
   },

   -- angelic
   {
      "sponkurtus2/angelic.nvim",
      lazy = not is_selected_colorscheme({ "angelic" }),
      priority = 1000,
   },

   -- kanagawa
   {
      "rebelot/kanagawa.nvim",
      lazy = true,
      priority = 1000,
      opts = {
         transparent = true, -- transparent background
         colors = {
            theme = {
               all = {
                  ui = {
                     bg_gutter = "none",
                  },
               },
            },
         },
         theme = "dragon", -- "wave" | "dragon" | "lotus"
      },
   },

   -- monokai-pro
   {
      "loctvl842/monokai-pro.nvim",
      lazy = true,
      priority = 1000,
      opts = {
         transparent_background = true,
         devicons = true, -- highlight the icons of `nvim-web-devicons`
         background_clear = {
            "float_win",
            "toggleterm",
            "telescope",
            "which-key",
            "renamer",
            "notify",
            "neo-tree",
            "bufferline", -- better used if background of `neo-tree` or `nvim-tree` is cleared
         }, -- "float_win", "toggleterm", "telescope", "which-key", "renamer", "neo-tree", "nvim-tree", "bufferline"
         ---@param c { base: { dimmed3: string } }
         override = function(c)
            return {
               -- Subtle static indent guides
               IblIndent = { fg = c.base.dimmed3 },
               SnacksIndent = { fg = c.base.dimmed3 },
               -- Scope/context lines keep default bright colors for visibility
            }
         end,
      },
   },

   -- Rosé Pine
   {
      "rose-pine/neovim",
      name = "rose-pine",
      lazy = not is_selected_colorscheme({ "rose-pine" }),
      priority = 1000,
      opts = {
         styles = {
            -- Native rose-pine transparency. Must be true: with
            -- `extend_background_behind_borders = true` and this false,
            -- rose-pine forces an opaque `palette.surface` bg on Normal,
            -- which breaks transparent mode.
            transparency = true,
         },

         groups = {
            h6 = "foam",
         },

         -- NOTE: Highlight groups are extended (merged) by default.
         -- Disable this per group via `inherit = false`.
         highlight_groups = {
            -- Keep Diffview side panels transparent with rosé pine.
            DiffviewNormal = { bg = "NONE" },
            DiffviewWinSeparator = { bg = "NONE" },
         },
      },
   },

   -- Configure and load colorscheme
   {
      "LazyVim/LazyVim",
      opts = function()
         -- Guard: if scheme missing at load time, fall back to the default.
         vim.api.nvim_create_autocmd("VimEnter", {
            once = true,
            callback = function()
               local ok = pcall(vim.cmd.colorscheme, SELECTED_COLORSCHEME)
               if not ok then
                  pcall(vim.cmd.colorscheme, DEFAULT_COLORSCHEME)
               end
            end,
         })

         -- Save choice on ColorScheme change so it persists across restarts.
         vim.api.nvim_create_autocmd("ColorScheme", {
            callback = function(ev)
               local fw = io.open(COLORSCHEME_FILE, "w")
               if fw then
                  fw:write(ev.match .. "\n")
                  fw:close()
               end
            end,
         })

         return {
            colorscheme = SELECTED_COLORSCHEME,
            news = { lazyvim = true, neovim = true },
         }
      end,
   },
}
