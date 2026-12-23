return {
  "nvim-neotest/neotest",
  opts = {
    adapters = {
      ["neotest-rspec"] = {
        rspec_cmd = function()
          return { "bundle", "exec", "rspec" }
        end,
      },
    },
  },
}
