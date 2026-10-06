require("bunny"):setup({
    hops = {},
    desc_strategy = "path",
    ephemeral = true,
    tabs = true,
    notify = false,
    fuzzy_cmd = "fzf"
})

require("git"):setup {
	order = 1500,
}
