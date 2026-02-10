--- @since 26.1.22

local function get_local_module(name)
    local info = debug.getinfo(1, 'S')
    local src = info and info.source or ''
    local dir = src:match("@?(.*[\\/])") or ''
    if dir ~= '' then
        local ok, mod = pcall(dofile, dir .. name .. '.lua')
        if ok and mod then
            return mod
        end
    end
    return require(name)
end

local migemo = require('.migemo')

local function setup(state, opts)
    migemo.setup(state, opts)
end

local function prompt()
    return ya.input {
        title = "Migemo filter:",
        pos = { "top-center", y = 2, w = 50 },
        realtime = true,
        debounce = 0.01
    }
end

local function entry()
    local input = prompt()

    while true do
        local value, event = input:recv()
        if event ~= 1 and event ~= 3 then
            ya.emit("escape", { filter = true })
            break
        end

        local re = migemo.make_regex(value or '')
        ya.emit("filter_do", { re, smart = true })
        --ya.emit("find_do", { re, smart = true })
        if event == 1 then
            break
        end
    end
end

return {
    setup = setup,
    entry = entry
}
