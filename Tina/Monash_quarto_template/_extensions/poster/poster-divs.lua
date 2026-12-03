-- Quarto-to-Typst structural blocks for the Monash poster.
-- Original implementation; keeps the Markdown content editable and reproducible.
local function raw(code) return pandoc.RawBlock('typst', code) end
local function escape_text(s)
  s = tostring(s or '')
  s = s:gsub('\\', '\\\\'):gsub('#', '\\#'):gsub('%[', '\\['):gsub('%]', '\\]')
  return s
end
local function attribute(el, key, fallback)
  return el.attributes[key] or fallback
end
local function body_block(opening, blocks, closing)
  local result = {raw(opening)}
  for _, block in ipairs(blocks) do table.insert(result, block) end
  table.insert(result, raw(closing))
  return result
end
local function has(el, class)
  for _, item in ipairs(el.classes) do if item == class then return true end end
  return false
end
-- Validated weights for a local, within-column grid.
local function widths(value, count)
  if not value then return nil end
  local w = {}
  for part in value:gmatch('[^,]+') do
    local n = tonumber(part:match('^%s*(%d+%.?%d*)%s*$'))
    if not n or n <= 0 then return nil end
    table.insert(w, tostring(n) .. 'fr')
  end
  if #w ~= count then return nil end
  return table.concat(w, ', ')
end
-- Layout dimensions: numeric values are pt; explicit pt/mm/cm/in/% accepted.
-- Reject invalid values rather than injecting arbitrary text into Typst.
local function dimension(value, default, allow_percent)
  if not value or value == '' then return default end
  local n, unit = value:match('^%s*(%d+%.?%d*)%s*([%a%%]+)%s*$')
  if not n then
    n = value:match('^%s*(%d+%.?%d*)%s*$')
    unit = 'pt'
  end
  if not n then return default end
  if unit ~= 'pt' and unit ~= 'mm' and unit ~= 'cm' and unit ~= 'in'
     and not (allow_percent and unit == '%') then return default end
  if tonumber(n) <= 0 then return default end
  return n .. unit
end
local function card_dimension(el, key, default, allow_percent)
  local v = attribute(el, key)
  local converted = dimension(v, default, allow_percent)
  if v and v ~= '' and converted == default and v ~= default then
    io.stderr:write('Invalid poster-card ' .. key .. '=' .. tostring(v) .. '; using default.\n')
  end
  return converted
end
local function div(el)
  if has(el, 'poster-card') or has(el, 'poster-box') then
    local title = escape_text(attribute(el, 'title', 'SECTION'))
    local tone = attribute(el, 'tone', 'light')
    if has(el, 'highlight') then tone = 'medium' end
    if has(el, 'alert') then tone = 'dark' end
    if tone ~= 'light' and tone ~= 'soft' and tone ~= 'medium' and tone ~= 'dark' then
      tone = 'light'
    end
    local space = tonumber(attribute(el, 'space', '12'))
    if not space or space < 0 or space > 100 then space = 12 end
    local width = card_dimension(el, 'width', '100%', true)
    local height = card_dimension(el, 'height', 'auto', false)
    local title_size = card_dimension(el, 'title-size', 'none', false)
    return body_block('#poster-card(title: [' .. title .. '], tone: "' .. tone ..
      '", card-width: ' .. width .. ', card-height: ' .. height ..
      ', title-size: ' .. title_size .. ', extra-space: ' .. tostring(space) .. 'pt)[', el.content, ']')
  end
  if has(el, 'poster-takeaway') then
    local label = escape_text(attribute(el, 'label', 'KEY FINDING'))
    return body_block('#poster-takeaway(label: [' .. label .. '])[', el.content, ']')
  end
  if has(el, 'poster-surface') then
    return body_block('#poster-surface[', el.content, ']')
  end
  if has(el, 'poster-grid') then
    -- Directly nested divs are grid cells; the divs' attributes are not needed.
    local cells = {}
    for _, child in ipairs(el.content) do
      if child.t == 'Div' then table.insert(cells, child.content) end
    end
    if #cells < 2 or #cells > 4 then
      io.stderr:write('poster-grid needs 2 to 4 direct nested div cells; leaving content in flow.\n')
      return el.content
    end
    local args = widths(attribute(el, 'widths'), #cells)
    if not args then
      args = {}
      for i = 1, #cells do args[i] = '1fr' end
      args = table.concat(args, ', ')
    end
    local blocks = {raw('#grid(columns: (' .. args .. '), gutter: 13pt,')}
    for _,cell in ipairs(cells) do
      table.insert(blocks, raw('['))
      for _,item in ipairs(cell) do table.insert(blocks, item) end
      table.insert(blocks, raw('],'))
    end
    table.insert(blocks, raw(')'))
    return blocks
  end
  if has(el, 'poster-colbreak') then return raw('#colbreak()') end
  return nil
end
return { {Div = div} }
