local monitor = peripheral.find("monitor")

local function write(line, text, color)
    monitor.setCursorPos(1, line)
    monitor.clearLine()
    if monitor.isColor() and color then monitor.setTextColor(color) end

    monitor.write(text)
    if monitor.isColor() then monitor.setTextColor(colors.white) end
end
while true do
    write(1, "Foobar")
end