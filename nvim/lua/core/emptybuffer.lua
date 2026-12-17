-- IDE-like buffer lifecycle for the empty "[No Name]" buffer:
-- when a real file is opened, unmodified empty buffers are swept away; when
-- the last real file closes, a fresh empty buffer is put back in view.
local api = vim.api

local function is_file_buffer(buf)
    return api.nvim_buf_is_valid(buf)
        and api.nvim_buf_is_loaded(buf)
        and api.nvim_buf_get_name(buf) ~= ''
        and vim.bo[buf].buftype == ''
end

local function has_file_buffer()
    for _, buf in ipairs(api.nvim_list_bufs()) do
        if is_file_buffer(buf) then return true end
    end
    return false
end

local function empty_buffers()
    local out = {}
    for _, buf in ipairs(api.nvim_list_bufs()) do
        -- loaded no-name scratch buffers only:
        -- keeps neo-tree / undotree / terminal / help (buftype ~= '') and
        -- something you actually typed (modified) out of the sweep
        if
            api.nvim_buf_is_valid(buf)
            and api.nvim_buf_is_loaded(buf)
            and api.nvim_buf_get_name(buf) == ''
            and vim.bo[buf].buftype == ''
            and not vim.bo[buf].modified
        then
            out[#out + 1] = buf
        end
    end
    return out
end

local group = api.nvim_create_augroup('empty-buffer-cleanup', { clear = true })

api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
    group = group,
    callback = function(ev)
        if api.nvim_buf_get_name(ev.buf) == '' or vim.bo[ev.buf].buftype ~= '' then return end

        vim.schedule(function()
            for _, buf in ipairs(empty_buffers()) do
                -- close windows still showing it so no empty husk stays behind
                if #api.nvim_list_wins() > 1 then
                    for _, win in ipairs(api.nvim_list_wins()) do
                        if api.nvim_win_is_valid(win) and api.nvim_win_get_buf(win) == buf then
                            api.nvim_win_close(win, true)
                            break -- one close per buffer, they're unique per window
                        end
                    end
                end
                api.nvim_buf_delete(buf, { force = true })
            end
        end)
    end,
})

api.nvim_create_autocmd({ 'BufUnload', 'BufWipeout' }, {
    group = group,
    callback = function(ev)
        if api.nvim_buf_get_name(ev.buf) == '' then return end

        vim.schedule(function()
            -- don't resurrect buffers while quitting, or when files remain
            if vim.v.exiting ~= nil or has_file_buffer() then return end

            local empty = api.nvim_create_buf(true, false)
            if api.nvim_win_is_valid(0) then api.nvim_win_set_buf(0, empty) end
        end)
    end,
})
