return {
  "saghen/blink.cmp",
  version = "1.*", -- release tag: ships a prebuilt fuzzy matcher
  opts = {
    keymap = { preset = "super-tab" }, -- Tab accepts (and jumps snippets), Shift-Tab back, Ctrl-n/p move
    completion = { documentation = { auto_show = true } },
    signature = { enabled = true },
  },
}
