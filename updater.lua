local base_url = "https://raw.githubusercontent.com/nevemlaci/ComputerCraft-Scripts/refs/heads/master/"

local files = {
    "test.lua"
}

local cache_buster = "?t=" .. tostring(os.epoch("utc"))edit 

for _, file in ipairs(files) do
    if fs.exists(file) then
        fs.delete(file)
    end

    print("Downloading " .. file .. "...")
    shell.run("wget", base_url .. file .. cache_buster, file)
end

print("All files updated!")