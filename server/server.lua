local Proxy = module("vrp", "lib/Proxy")
local Tunnel = module("vrp", "lib/Tunnel")

vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP", GetCurrentResourceName())

local playersInArea = {}

RegisterServerEvent("GodKong:EnterArea")
AddEventHandler("GodKong:EnterArea", function()
    local source = source
    local user_id = vRP.getUserId({source})
    if user_id == nil then return end

    if vRP.tryGetInventoryItem({user_id, cfg.ticket_code, 1}) then
        vRPclient.notify(source, {"마약공장 입장에 성공했습니다!"})
        playersInArea[source] = true
        TriggerClientEvent("GodKong:AutoDrug", source)
    else
        vRPclient.notify(source, {"마약공장 입장에 실패했습니다! ( 마약공장 입장권 없음 )"})
        TriggerClientEvent("GodKong:TeleportPlayer", source, -622.90783691406, -1619.9879150391, 33.010555267334)
    end
end)

RegisterServerEvent("GodKong:LeaveArea")
AddEventHandler("GodKong:LeaveArea", function()
    local source = source
    playersInArea[source] = nil
    TriggerClientEvent("GodKong:StopDrug", source)
end)

RegisterServerEvent("GodKong:DrugStart")
AddEventHandler("GodKong:DrugStart", function()
    local source = source
    local user_id = vRP.getUserId({source})
    if user_id == nil then return end

    Citizen.CreateThread(function()
        while playersInArea[source] do
            Citizen.Wait(3000)

            if vRP.tryGetInventoryItem({user_id, cfg.seed_item, 1}) then
                vRP.giveInventoryItem({user_id, cfg.drug_item, 2, true})
            else
                vRPclient.notify(source, {"대마씨가 부족하여 마약 제조를 중단합니다."})
                break
            end
        end
        TriggerClientEvent("GodKong:TeleportPlayer", source, -622.90783691406, -1619.9879150391, 33.010555267334)
    end)
end)

RegisterServerEvent("GodKong:DrugStop")
AddEventHandler("GodKong:DrugStop", function()
    local source = source
    playersInArea[source] = nil
end)