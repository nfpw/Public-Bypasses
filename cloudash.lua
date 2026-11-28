local fg, il, db, tp, pr, pc, gc, gu, sc, hf = filtergc, islclosure, debug, type, pairs, pcall, debug.getconstants, debug.getupvalues, debug.setconstant, hookfunction
local dm = function() return true end

for _, o in pr(fg("function", {}, false)) do
    if il(o) then
        local s, c = pc(gc, o)
        if s and c then
            local hs, hfs, hl, wi = false, false, false, nil
            
            for i, v in pr(c) do
                if v == "send" then hs = true end
                if v == "FireServer" then hfs = true end
                if v == "LocalPlayer" then hl = true end
                if v == 5 then wi = i end
            end
            
            if hs or hfs then
                local us, u = pc(gu, o)
                if us and u then
                    for _, uv in pr(u) do
                        if tp(uv) == "table" then
                            if hs then
                                local ss, sv = pc(function() return uv.send end)
                                if ss and sv then
                                    pc(hf, sv, dm)
                                end
                            end
                            if hfs then
                                local fs, fv = pc(function() return uv.FireServer end)
                                if fs and fv then
                                    pc(hf, fv, dm)
                                end
                            end
                        end
                    end
                end
            end
            
            if hl and wi then
                pc(sc, o, wi, 99999999999999)
            end
        end
    end
end

local lp = cloneref(game.GetService(game, "Players")).LocalPlayer

local function sf(char)
    if not char or not char.Parent then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 5)
    if not hrp then return end
    
    for _, cn in pr(getconnections(hrp.ChildAdded)) do
        pc(function() cn:Disconnect() end)
    end
end

if lp.Character then
    sf(lp.Character)
    lp.Character.Destroying:Connect(function() end)
end

lp.CharacterAdded:Connect(function(char)
    sf(char)
    char.ChildAdded:Connect(function(c)
        if c.Name == "HumanoidRootPart" then
            sf(char)
        end
    end)
end)
