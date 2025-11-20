local spr = app.activeSprite
if not spr then return end

local function save_palette(filename)
    local ncolors = #spr.palettes[1]
    local f = io.open(filename, "w")
    f:write(string.format('void setupPalette(int lutNo){'))
    for i = 0, ncolors-1 do
       local c = spr.palettes[1]:getColor(i)
       local r = c.red
       local g = c.green
       local b = c.blue
       local a = c.alpha
       f:write(string.format('\tgraphicsDefineColor(lutNo, %d, %d, %d, %d);\n',i,r,g,b))
    end
    f:write(string.format('}\n'));
    f:close()
end

local function enable_button(dlg, button_id)
    dlg:modify{ id=button_id, enabled=true }
end

local save_dlg = Dialog("Save Palette as LLVM-MOS C Calls")
save_dlg:file{ id="llvm_out",
               label="Filename: ",
               filename="palette.c",
               open=false,
               save=true,
               filetypes={ "c", "txt" },
               onchange=function() enable_button(save_dlg, "save") end}
save_dlg:button{ id="save", text="Save", enabled=false }
save_dlg:button{ id="cancel", text="Cancel" }
save_dlg:show()

local data = save_dlg.data
if data.save then
    save_palette(data.llvm_out)
end

