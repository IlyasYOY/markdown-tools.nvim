local t = require "test.testutil"
require "test.setup"
local config = require "markdown-tools.config"

local function has_error(fn, expected)
    t.matches(expected, t.pcall_err(fn), true)
end

t.describe("markdown-tools.config", function()
    t.before_each(function()
        config.resolve()
    end)

    t.after_each(function()
        config.resolve()
    end)

    t.it("returns independent defaults", function()
        local first = config.defaults()
        first.tasks.marker = "+"
        t.eq("-", config.defaults().tasks.marker)
    end)

    t.it("normalizes feature and registration shorthands", function()
        local resolved = config.resolve {
            links = false,
            commands = false,
            keymaps = false,
        }
        t.eq(false, resolved.links.enabled)
        t.eq(false, resolved.commands.wrap_links)
        t.eq(false, resolved.commands.cycle_task)
        t.eq(false, resolved.commands.pdf)
        t.eq(false, resolved.keymaps.link)
    end)

    t.it("rejects invalid configuration", function()
        has_error(function()
            config.resolve { tasks = { marker = ">" } }
        end, "tasks.marker")
        has_error(function()
            config.resolve { links = { treesitter = "always" } }
        end, "links.treesitter")
        has_error(function()
            config.resolve { pdf = { extra_args = "not-a-list" } }
        end, "pdf.extra_args")
    end)
end)
