local zones = {
    {
        points = {
            vector3(-625.70446777344, -1626.4560546875, 33.010532379150-1),
            vector3(-622.64117431641, -1626.5405273438, 33.01053237915-1),
            vector3(-611.50225830078, -1627.7583007813, 33.010585784912-1),
            vector3(-607.87463378906, -1627.8564453125, 33.010593414307-1),
            vector3(-607.27386474609, -1626.5224609375, 33.010593414307-1),
            vector3(-604.21923828125, -1626.94921875, 33.010578155518-1),
            vector3(-605.07220458984, -1634.6107177734, 33.03303527832-1),
            vector3(-626.43127441406,-1632.7296142578,33.046859741211-1),
            vector3(-625.84436035156,-1626.5111083984,33.010581970215-1)
        }
    },
}

local area = pArea({
    height = 50,
    color = {255, 0, 0, 50},
    border = {255, 0, 0, 200},
    fade = 100, 
    wallFade = 50,
    threshold = 5,
    numbered = false
})

for _, zone in ipairs(zones) do
    for _, point in ipairs(zone.points) do
        area.addPoint(point)
    end
end

local isInArea = false
local timer = 0
local timerActive = false

Citizen.CreateThread(function()
    while true do
        Wait(0)

        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)

        if area.isInside(playerCoords) then
            if not isInArea then
                isInArea = true
                timer = 1800
                timerActive = true
                TriggerServerEvent("GodKong:EnterArea")
            end
        else
            if isInArea then
                isInArea = false
                timerActive = false
                TriggerServerEvent("GodKong:LeaveArea")
            end
        end

        area.draw()
    end
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if timerActive and timer > 0 then
            timer = timer - 1
            if timer == 0 then
                TriggerServerEvent("GodKong:LeaveArea")
                timerActive = false
            end
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Wait(0)
        if timerActive and timer > 0 then
            DrawTextOnScreen("대마초 제조 공장 이용시간 -  " .. math.floor(timer / 60) .. "분 " .. (timer % 60) .. "초", 0.5, 0.85)
        end
    end
end)


RegisterNetEvent("GodKong:TeleportPlayer")
AddEventHandler("GodKong:TeleportPlayer", function(x, y, z)
    local ped = PlayerPedId()
    SetEntityCoords(ped, x, y, z, false, false, false, false)
end)

RegisterNetEvent("GodKong:AutoDrug")
AddEventHandler("GodKong:AutoDrug", function()
    TriggerServerEvent("GodKong:DrugStart")
end)

RegisterNetEvent("GodKong:StopDrug")
AddEventHandler("GodKong:StopDrug", function()
    TriggerServerEvent("GodKong:DrugStop")
end)

function DrawTextOnScreen(text, x, y)
    RegisterFontFile("NanumSquare_acEB")
    local fontid = RegisterFontId("NanumSquare_acEB")
    SetTextFont(fontid)
    SetTextProportional(1)
    SetTextScale(0.45, 0.45)
    SetTextColour(255, 255, 255, 255)
    SetTextDropShadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(1)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x, y)
end