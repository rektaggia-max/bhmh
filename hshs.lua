local function listRemoteEventsVars(parent)
    -- Find all RemoteEvent objects in the parent container
    local remotes = parent:GetDescendants()
    for _, remote in ipairs(remotes) do
        if remote:IsA("RemoteEvent") then
            print("RemoteEvent found: " .. remote:GetFullName())

            -- List key properties and their current values
            print("Properties:")
            for _, property in ipairs({"Name", "Archivable", "ClassName", "Visible"}) do
                if pcall(function() return remote[property] end) then
                    print(" - " .. property .. ": " .. tostring(remote[property]))
                end
            end

            -- List variables (children) of the RemoteEvent if any (rare but possible)
            local children = remote:GetChildren()
            if #children > 0 then
                print("Variables/Children:")
                for _, child in ipairs(children) do
                    print(" - " .. child.Name .. " (" .. child.ClassName .. ")")
                end
            else
                print("No child variables.")
            end

            print("-------------------------------")
        end
    end
end

-- Example usage: list all RemoteEvents in ReplicatedStorage
listRemoteEventsVars(game:GetService("ReplicatedStorage"))
