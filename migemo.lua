--- @since 26.1.22

local get_options = ya.sync(
    function(st)
        return {
            cmigemo_cmd = st.cmigemo_cmd,
            dict_path = st.dict_path,
        }
    end
)

local function quote_arg(s)
    if not s then
        return '""'
    end
    s = tostring(s)
    s = s:gsub('"', '\\"')
    return '"' .. s .. '"'
end

local M = {}

function M.setup(state, opts)
    if type(opts) ~= 'table' then
        return
    end
    if opts.cmigemo_cmd then
        M.cmigemo_cmd = opts.cmigemo_cmd;
    else
        M.cmigemo_cmd = 'cmigemo'
    end
    if opts.dict then
        M.dict_path = opts.dict;
    end
    ya.dbg('setup called: cmigemo_cmd=', opts.cmigemo_cmd, ' dict_path=', opts.dict)
end

function M.make_regex(query)
    if type(query) ~= 'string' or query == '' then
        return query
    end

    local opt = get_options()
    local cmd
    if opt.dict_path ~= '' then
        cmd = string.format('%s -d %s -w %s', opt.cmigemo_cmd, quote_arg(opt.dict_path), quote_arg(query))
    else
        cmd = string.format('%s -w %s', opt.cmigemo_cmd, quote_arg(query))
    end
    local f, perr = io.popen(cmd)
    if not f then
        ya.dbg('popen failed: %s', tostring(perr));
        return query
    end
    local out = f:read('*a') or ''
    local ok, cerr = pcall(function()
        f:close()
    end)
    if not ok then
        ya.dbg('close error: ', tostring(cerr))
    end

    out = out:gsub('\r', '')
    out = out:gsub('\n+$', '')
    if out == '' then
        return query
    end
    return out
end

return M
