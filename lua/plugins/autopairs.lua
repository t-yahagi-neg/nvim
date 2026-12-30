return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",

    opts = {
      check_ts = false,
      map_cr = true,
      map_bs = true,
      map_c_h = false,
      map_c_w = false,
      enable_check_bracket_line = true,
      enable_afterquote = true,
      enable_moveright = true,
      enable_bracket_in_quote = true,
      enable_abbr = false,
    },
  },
}
