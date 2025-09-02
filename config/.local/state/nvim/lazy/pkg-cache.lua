return {version=12,pkgs={{dir="/root/.local/share/nvim/lazy/plenary.nvim",name="plenary.nvim",spec={"nvim-lua/plenary.nvim",lazy=true,},file="community",source="lazy",},{dir="/root/.local/share/nvim/lazy/telescope.nvim",name="telescope.nvim",spec={"telescope.nvim",specs={{"nvim-lua/plenary.nvim",lazy=true,},},build=false,},file="telescope.nvim-scm-1.rockspec",source="rockspec",},{dir="/root/.local/share/nvim/lazy/yazi.nvim",name="yazi.nvim",spec=function()
-- This file is used to define the dependencies of this plugin when the user is
-- using lazy.nvim.
--
-- If you are curious about how exactly the plugins are used, you can use e.g.
-- the search functionality on Github.
--
--https://lazy.folke.io/packages#lazy

---@module "lazy"
---@module "yazi"

---@type LazySpec
return {
  -- Needed for file path resolution mainly
  --
  -- https://github.com/nvim-lua/plenary.nvim/
  { "nvim-lua/plenary.nvim", lazy = true },

  {
    "mikavilpas/yazi.nvim",
    ---@type YaziConfig | {}
    opts = {},
    cmd = {
      "Yazi",
      "Yazi cwd",
      "Yazi toggle",
    },
  },
}

end,file="lazy.lua",source="lazy",},},}