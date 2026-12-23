-- ~/.config/nvim/lua/plugins/thesaurus.lua
return {
  {
    "saghen/blink.cmp",
    dependencies = { "archie-judd/blink-cmp-words" },
    opts = {
      keymap = {
        ["<M-d>"] = {
          function(cmp)
            cmp.show({ providers = { "dictionary" } })
          end,
        },
        ["<M-s>"] = {
          function(cmp)
            cmp.show({ providers = { "thesaurus" } })
          end,
        },
      },
      sources = {
        -- per_filetype = {
        --   markdown = { inherit_defaults = true, "thesaurus" },
        --   text = { inherit_defaults = true, "thesaurus" },
        -- },
        providers = {
          thesaurus = {
            name = "blink-cmp-words",
            module = "blink-cmp-words.thesaurus",
            max_items = 10,
            opts = {
              score_offset = 0,
              definition_pointers = { "&", "!", "@", "+" },
              similarity_pointers = { "&" },
              similarity_depth = 1,
            },
          },
          dictionary = {
            name = "blink-cmp-words",
            module = "blink-cmp-words.dictionary",
            -- All available options
            opts = {
              -- The number of characters required to trigger completion.
              -- Set this higher if completion is slow, 3 is default.
              dictionary_search_threshold = 3,

              -- See above
              score_offset = 0,

              -- See above
              definition_pointers = { "!", "&", "^" },
            },
          },
        },
      },
    },
  },
}
