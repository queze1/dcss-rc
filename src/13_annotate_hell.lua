-- Automatically add an annotation to Hell so you don't go back up by accident
if annotated_hell ~= true
then
    annotated_hell = false
else
    table.insert(chk_lua_save, function() return "annotated_hell = true" end)
end

function AnnotateHell()
    if not annotated_hell and you.branch() == "Hell" then
        crawl.sendkeys("!h!hell warning" .. string.char(13))
        annotated_hell = true
        table.insert(chk_lua_save, function() return "annotated_hell = true" end)
    end
end
