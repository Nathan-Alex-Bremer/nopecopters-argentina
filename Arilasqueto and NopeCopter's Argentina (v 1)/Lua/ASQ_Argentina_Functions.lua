-- Rosas Argentina Functions
-- Author: NopeCopter
--==========================================================================================================================
-- includes
--==========================================================================================================================
include("FLuaVector.lua")
include("PlotIterators.lua")
include("IconSupport")
----------------------------------------------------------------------------------------------------------------------------
-- JFD_IsCivilisationActive
----------------------------------------------------------------------------------------------------------------------------
function JFD_IsCivilisationActive(civilisationID)
	for iSlot = 0, GameDefines.MAX_MAJOR_CIVS-1, 1 do
		local slotStatus = PreGame.GetSlotStatus(iSlot)
		if (slotStatus == SlotStatus["SS_TAKEN"] or slotStatus == SlotStatus["SS_COMPUTER"]) then
			if PreGame.GetCivilization(iSlot) == civilisationID then
				return true
			end
		end
	end

	return false
end
----------------------------------------------------------------------------------------------------------------------------
--HasTrait
----------------------------------------------------------------------------------------------------------------------------
function HasTrait(player, traitID)
	if isCPDLL then 
		return player:HasTrait(traitID)
	else
		local leaderType = GameInfo.Leaders[player:GetLeaderType()].Type
		local traitType  = GameInfo.Traits[traitID].Type
		for row in GameInfo.Leader_Traits("LeaderType = '" .. leaderType .. "' AND TraitType = '" .. traitType .. "'") do
			return true
		end
	end
	return false
end
----------------------------------------------------------------------------------------------------------------------------
--JFD's Specialist counting scheme
----------------------------------------------------------------------------------------------------------------------------
-- Probably not necessary here but I'm leaving it in to make it easier to find again if I do
--g_Specialists_Table
local g_Specialists_Table = {}
local g_Specialists_Count = 1
for row in DB.Query("SELECT ID FROM Specialists WHERE ID > 0;") do     
    g_Specialists_Table[g_Specialists_Count] = row.ID
    g_Specialists_Count = g_Specialists_Count + 1
end

--Player:GetTotalSpecialistCount
function Player.GetTotalSpecialistCount(player, specialistID, city)
    local numSpecialist = 0
    if specialistID then
        if city then
            numSpecialist = numSpecialist + city:GetSpecialistCount(specialistID)
        else
            for city in player:Cities() do
                numSpecialist = numSpecialist + city:GetSpecialistCount(specialistID)
            end    
        end    
    else
        if city then
            --g_Specialists_Table
            local specialistsTable = g_Specialists_Table
            local numSpecialists = #specialistsTable
            for index = 1, numSpecialists do
                local ID = specialistsTable[index]
                numSpecialist = numSpecialist + city:GetSpecialistCount(ID)
            end
        else
            for city in player:Cities() do
                --g_Specialists_Table
                local specialistsTable = g_Specialists_Table
                local numSpecialists = #specialistsTable
                for index = 1, numSpecialists do
                    local ID = specialistsTable[index]
                    numSpecialist = numSpecialist + city:GetSpecialistCount(ID)
                end
            end    
        end    
    end    
    return numSpecialist
end

----------------------------------------------------------------------------------------------------------------------------
-- Specialist Helper Functions
----------------------------------------------------------------------------------------------------------------------------

-- Thanks, TopHat!

local tSpecialistBuildings = {}
for row in DB.Query("SELECT * FROM Buildings WHERE SpecialistCount > 0") do
  tSpecialistBuildings[row.ID] = true
end

function GetNumEmptySpecialistSlots(pCity)
  local iNumEmptySlots = 0
  for k, v in pairs(tSpecialistBuildings) do
    if pCity:IsHasBuilding(k) then
      local iEmptySlotsHere = pCity:GetNumSpecialistsAllowedByBuilding(k) - pCity:GetNumSpecialistsInBuilding(k)
      iNumEmptySlots = iNumEmptySlots + iEmptySlotsHere
    end
  end
  return iNumEmptySlots
end

----------------------------------------------------------------------------------------------------------------------------
-- Globals
----------------------------------------------------------------------------------------------------------------------------
local activePlayerID 									= Game.GetActivePlayer()
local activePlayer 										= Players[activePlayerID]
local activePlayerTeam 									= Teams[Game.GetActiveTeam()]
local civilizationRosasArgentinaID						= GameInfoTypes["CIVILIZATION_ASQ_ARGENTINA"]
local isRosasArgentinaCivActive 						= JFD_IsCivilisationActive(civilizationRosasArgentinaID)
local isRosasArgentinaActivePlayer 						= activePlayer:GetCivilizationType() == civilizationRosasArgentinaID -- Not used right now
-- unique components 
local traitArilasquetoArgentinaID						= GameInfoTypes["TRAIT_ASQ_ARGENTINA_ROSAS"]
local buildingMazorcaID									= GameInfoTypes["BUILDING_ASQ_MAZORCA"]
local unitEscoltaLibertadID								= GameInfoTypes["UNIT_ASQ_ESCOLTA"]
-- dummy buildings
-- local promotionEscoltaLibertad 						= GameInfoTypes["PROMOTION_ASQ_ESCOLTA_LIBERTAD"] -- Unused
local buildingEmptySpecialistDummyID					= GameInfoTypes["BUILDING_ASQ_ARGENTINA_EMPTY_SPECIALIST_DUMMY"]
local buildingCultureDummyID 							= GameInfoTypes["BUILDING_ASQ_ARGENTINA_CULTURE_DUMMY"]
local yieldCultureID									= GameInfoTypes["YIELD_CULTURE"]
local yieldFoodID										= GameInfoTypes["YIELD_FOOD"]
local improvementFarmID									= GameInfoTypes["IMPROVEMENT_FARM"]
local improvementPastureID								= GameInfoTypes["IMPROVEMENT_PASTURE"]
local bSpyMarkerDummy 									= GameInfoTypes["BUILDING_ASQ_ARGENTINA_SPY_MARKER"]
local bMinusFoodDummy 									= GameInfoTypes["BUILDING_ASQ_ARGENTINA_MINUSFOOD_DUMMY"]
local defineWLTKDTurns 									= GameDefines["CITY_RESOURCE_WLTKD_TURNS"]

local mathCeil = math.ceil
local mathFloor = math.floor
local mathToInteger = math.tointeger
local convertTextKey = Locale.ConvertTextKey

if isRosasArgentinaCivActive then
	print("Rosas Argentina is in the game!")
end

-- =========================================================================================================================
-- UA code
-- =========================================================================================================================

----------------------------------------------------------------------------------------------------------------------------
-- UA: Worked Farms and Pastures produce Culture per empty Specialist slot
----------------------------------------------------------------------------------------------------------------------------
function RosasArgentina_UA1_PlayerDoTurn(playerID)
	-- Defines
	local pPlayer = Players[playerID]
	if pPlayer == nil then return end
	if not pPlayer:IsAlive() then return end
	if pPlayer:GetCivilizationType() ~= civilizationRosasArgentinaID then return end
	
	for cCity in pPlayer:Cities() do
		local emptySpecialistCount = GetNumEmptySpecialistSlots(cCity)
		-- print("Empty Specialists in city: " .. emptySpecialistCount)
		local improvementCount = 0
		
		if emptySpecialistCount > 0 then
			for i = 0, cCity:GetNumCityPlots(), 1 do
				local pPlot = cCity:GetCityIndexPlot(i)
				if pPlot and pPlot:GetOwner() == pPlayer:GetID() then
					if pPlot:GetWorkingCity() == cCity then
						if (pPlot:GetImprovementType() == improvementFarmID or pPlot:GetImprovementType() == improvementPastureID) then
							-- print("Found farm/pasture!")
							if pPlot:IsBeingWorked() then
								-- print("Found worked farm/pasture!")
								improvementCount = improvementCount + 1
								if pPlayer:IsHuman() then
									local iX = pPlot:GetX()
									local iY = pPlot:GetY()
									local culturePerFarmCount = (math.ceil(emptySpecialistCount/2))
									local sMessage = "[COLOR_POSITIVE_TEXT]+" .. culturePerFarmCount .. "[ENDCOLOR] [ICON_CULTURE]"
									Events.AddPopupTextEvent(HexToWorld(ToHexFromGrid(Vector2(iX, iY))), sMessage, 0)
								end
							end
						end
					end
				end
			end
		end
		
		-- print("Improvements in relevant city: " .. improvementCount)
		local cultureDummyCount = ((math.ceil(emptySpecialistCount/2)) * improvementCount)
		cCity:SetNumRealBuilding(buildingCultureDummyID, cultureDummyCount)
		-- print("Argentina Culture this turn: " .. cultureDummyCount)
	end
	
end


if isRosasArgentinaCivActive then
	GameEvents.PlayerDoTurn.Add(RosasArgentina_UA1_PlayerDoTurn)
end

----------------------------------------------------------------------------------------------------------------------------
-- UA: Trade Routes to puppeted cities provide extra Gold 
----------------------------------------------------------------------------------------------------------------------------
-- Adapted from more Rozvi code

function RosasArgentina_UA2_PlayerDoTurn(playerID)
	-- Defines
	local pPlayer = Players[playerID]
	if pPlayer == nil then return end
	if not pPlayer:IsAlive() then return end
	if pPlayer:GetCivilizationType() ~= civilizationRosasArgentinaID then return end
	local tradeRoutes = pPlayer:GetTradeRoutes()
	
	-- Check whether player has trade routes
	if tradeRoutes ~= nil then
		
		-- Loops over trade routes
		for tri, tRoute in pairs(tradeRoutes) do
			-- print("Looping over player trade routes!")
			-- Grabs the cities as variables
			local fromCity = tRoute.FromCity
			-- local fromCity = pPlayer:GetCityByID(tRoute.FromCity)
			local toPlayer = Players[tRoute.ToID]
			local toCity = tRoute.ToCity
			-- local toCity = toPlayer:GetCityByID(toCityID)
			
			
			-- Checks that we're sending a trade route to our own city and that it's a puppet
			if toPlayer and (toPlayer == pPlayer) then
				
				if ((fromCity:IsPuppet()) or (toCity:IsPuppet())) then
					-- print("At least one city is a puppet!")
				
					-- Calculating gold - this was originally gonna mimic an International Trade Route's Gold yields but some factors just weren't possible
					local goldTotal = 1
					
					local fromCityGoldYield = fromCity:GetYieldRate(GameInfoTypes["YIELD_GOLD"])
					local toCityGoldYield = toCity:GetYieldRate(GameInfoTypes["YIELD_GOLD"])
					
					-- print("From city Gold yield: ", fromCityGoldYield)
					-- print("To city Gold yield: ", toCityGoldYield)
					
					local fromCityResources = {}
					local fromCityResourceDiversity = 0
					local toCityResources = {}
					local toCityResourceDiversity = 0
					
					-- 10% of each city's base yields
					goldTotal = goldTotal + ((fromCityGoldYield * 0.1) + (toCityGoldYield * 0.1))
					-- print("Total: ", goldTotal)
					pPlayer:ChangeGold(goldTotal)
					
					-- TODO: Maybe add a bit of a Science bonus, if I can figure out how
				
					
				end
			end
			print('---')
		end
	end
end

if isRosasArgentinaCivActive then
	GameEvents.PlayerDoTurn.Add(RosasArgentina_UA2_PlayerDoTurn)
end


-- =========================================================================================================================
-- UU code
-- =========================================================================================================================

----------------------------------------------------------------------------------------------------------------------------
-- UU: No Penalty from Unhappiness, stronger for every puppeted city in the empire
----------------------------------------------------------------------------------------------------------------------------
-- Mostly written by myself, albeit using various other civs as reference

function RosasArgentina_UU_PlayerDoTurn(playerID)
	local pPlayer = Players[playerID]
	local puppetedCities = 0
	for city in pPlayer:Cities() do
		if city:IsPuppet() then
			puppetedCities = puppetedCities + 1
		end
	end
	
	-- Counteracting the penalty from Unhappiness
	local bonus = 1
	local happinessValue = (pPlayer:GetHappiness() - pPlayer:GetUnhappiness())
	-- print("Happiness:", happinessValue)
	if (happinessValue < 0) then -- TODO: Make sure this is net happiness and not just happiness yield
		if (happinessValue >= (-20)) then
			bonus = (1 / (1 + (0.02 * happinessValue)))
			-- print("Bonus: ", bonus)
		else
			bonus = (1 / (0.6))
			-- print("Bonus: ", bonus)
		end
	end
	
	-- Adding Combat Strength based on number of Puppeted cities
	for unit in pPlayer:Units() do
		if unit:GetUnitType() == unitEscoltaLibertadID then -- Could use promotion instead
			unit:SetBaseCombatStrength(GameInfo.Units[unitEscoltaLibertadID].Combat) -- I think resetting is necessary???? Not sure though
			
			unit:SetBaseCombatStrength((unit:GetBaseCombatStrength() + puppetedCities) * bonus) -- Counteracting unhappiness penalty and then adding bonus for puppets
		end
	end
end

GameEvents.PlayerDoTurn.Add(RosasArgentina_UU_PlayerDoTurn)

-- =========================================================================================================================
-- UB code
-- =========================================================================================================================

----------------------------------------------------------------------------------------------------------------------------
-- UB: Adopting a Policy gives a WLTKD in all cities
----------------------------------------------------------------------------------------------------------------------------
-- Stolen from JFD's Henry VIII

local function RosasArgentina_PlayerAdoptPolicy(playerID, policyID)

	local pPlayer = Players[playerID]
	if (not pPlayer:IsAlive()) then return end
	if pPlayer:IsBarbarian() then return end
	
	if pPlayer:GetCivilizationType() ~= civilizationRosasArgentinaID then return end
	local policy = GameInfo.Policies[policyID]
	local policyBranchType = policy.PolicyBranchType
	local policyBranchFinisher = GameInfo.PolicyBranchTypes[policyBranchType].FreeFinishingPolicy
	local policyBranchFinisherID = GameInfoTypes[policyBranchFinisher]
	if (not pPlayer:HasPolicy(policyBranchFinisherID)) then return end
	for city in pPlayer:Cities() do
		if city:IsHasBuilding(buildingMazorcaID) then
			local numWLTKD = city:GetWeLoveTheKingDayCounter()
			local numWLTKDTurns = (defineWLTKDTurns-numWLTKD)
			if numWLTKDTurns > 0 then
				city:ChangeWeLoveTheKingDayCounter(numWLTKDTurns)
				-- print("We Love the King Day!")
			end
		end
	end
end

if isRosasArgentinaCivActive then
	GameEvents.PlayerAdoptPolicy.Add(RosasArgentina_PlayerAdoptPolicy)
end

----------------------------------------------------------------------------------------------------------------------------
-- UB: Catching a Spy gives a WLTKD in the city that caught it
----------------------------------------------------------------------------------------------------------------------------
-- Stolen from LastSword's Catherine de Medici
-- Disabled for now because I can't get it to work and each time I try to test it I have to sit through 30 minutes for a 1/3 chance to trigger the effect

-- local ValidPlayerTable = {}
-- local gST = {}

-- function GiveTableOfValidBuildingPlayers(tab)
	-- for i, player in pairs(tab) do
		-- ValidPlayerTable[player] = 1;
	-- end
-- end

-- function GrabAllSpyData()
	-- -- print("Grabbing spy data")
	-- gST = {}
	-- for i, v in pairs(Players) do
		-- for j, a in pairs(v:GetEspionageSpies()) do
			-- if a.State == "TXT_KEY_SPY_STATE_DEAD" then
				-- -- print("Dead spy")
				-- -- print(i .. "x" .. a.AgentID)
				-- gST[i .. "x" .. a.AgentID] = Map.GetPlot(a.CityX, a.CityY)
			-- end
		-- end
	-- end
	
	-- for k, j in pairs(gST) do
		-- print("Looping over gST after GrabAllSpyData")
		-- print(k .. ": " .. j)
	-- end
-- end
-- GrabAllSpyData()

-- GameEvents.PlayerDoTurn.Add(function(iPlayer)
	-- -- print("Checking spies")
	-- if Players[iPlayer]:IsBarbarian() then
		-- GrabAllSpyData()
	-- else
		-- for k, j in pairs(gST) do
			-- -- print("Looping over gST in PlayerDoTurn")
			-- -- print(k .. ": " .. j)
		-- end
		-- for j, a in pairs(Players[iPlayer]:GetEspionageSpies()) do
			-- print("Looking at spy")
			-- if a.State == "TXT_KEY_SPY_STATE_DEAD" then
				-- -- print("Spy is dead")
				-- -- print("Correct ID: " .. iPlayer .. "x" .. a.AgentID)
				-- for k, j in pairs(gST) do
					-- -- print("Looping over gST when catching a spy")
					-- -- print(k .. ": " .. j)
				-- end
				-- if gST[iPlayer .. "x" .. a.AgentID] then
					-- -- print("Player caught a Spy!")
					-- AgentKilled(gST[iPlayer .. "x" .. a.AgentID])
				-- end
			-- end
		-- end
	-- end
-- end)

-- function AgentKilled(iPlot)
	-- print("AgentKilled")
	-- local iCity = iPlot:IsCity();
	-- if iCity then
		--print("City tile")
		 -- if iCity:IsHasBuilding(buildingMazorcaID) then
			-- print("City has Mazorca")
			-- local numWLTKD = iCity:GetWeLoveTheKingDayCounter()
			-- local numWLTKDTurns = (defineWLTKDTurns-numWLTKD)
			-- if numWLTKDTurns > 0 then
				-- iCity:ChangeWeLoveTheKingDayCounter(numWLTKDTurns)
				-- print("We Love the King Day!")
			-- end
		-- end
	-- end
-- end

----------------------------------------------------------------------------------------------------------------------------
-- UB: Spying on your own city converts some of the Food to Production
----------------------------------------------------------------------------------------------------------------------------
-- TopHat is the only reason I'm able to do this, thank you lad, stolen from Louis XI - left TopHat's comments mostly intact

-- This is ugly as hell, but I've done my best to provide clarifying comments

local tableSpiedUponCities = {}

-- The principles underlying this function are inspired by LS' Benin.
-- The table is necessary for two purposes:
-- (1) as an easy way to cycle through cities that need their dummy buildings removed
-- (2) as a means of city marking that won't get erased when the city is captured
-- We need (2) because of the UU's ability (gold gain from city capture).
function MarkCitiesSpiedOnAtGameStart()
	for k, pPlayer in pairs(Players) do
		if not pPlayer:IsAlive() then return end
		if pPlayer and pPlayer:GetCivilizationType() == civilizationRosasArgentinaID then
			if pPlayer:GetCapitalCity() then
				for cCity in pPlayer:Cities() do
					if cCity:IsHasBuilding(bSpyMarkerDummy) then
						local iPlotIndex = cCity:Plot():GetPlotIndex()
						tableSpiedUponCities[iPlotIndex] = true
					end
				end
			end
		end
	end
end

-- Chunks of this function are taken from the Lua for bouncymischa's Forsworn
function UpdateWhichCitiesSpiedOn(playerID)
	local pPlayer = Players[playerID]
	if not pPlayer:IsAlive() then return end
	if pPlayer and pPlayer:GetCivilizationType() == civilizationRosasArgentinaID then
		-- this for loop removes the dummy building and table from cities
		-- which is necessary so that you stop getting bonuses from cities you're no longer spying on
		-- "TSUC" stands for tableSpiedUponCities
		for kTSUC, vTSUC in pairs(tableSpiedUponCities) do -- NECESSARY
			if vTSUC then
				tableSpiedUponCities[kTSUC] = false
			end
			local kPlot = Map.GetPlotByIndex(kTSUC)
			if kPlot:IsCity() then
				local cCityToClean = kPlot:GetPlotCity()
				if cCityToClean:IsHasBuilding(bSpyMarkerDummy) then
					cCityToClean:SetNumRealBuilding(bSpyMarkerDummy, 0)
					cCityToClean:SetNumRealBuilding(bMinusFoodDummy, 0)
				end
			end
		end
		if pPlayer:GetNumSpies() < 1 then return end
		-- this for loop marks currently spied-upon cities
		-- "GES" stands for GetEspionageSpies
		for kGES, vGES in pairs(pPlayer:GetEspionageSpies()) do -- NECESSARY
			local pTargetPlot = Map.GetPlot(vGES.CityX, vGES.CityY)
			if pTargetPlot then
				local cTargetCity = pTargetPlot:GetPlotCity()
				if cTargetCity:GetOwner() == playerID then
				
					-- Calculating how much Food needs to be converted into Production
					local foodTotal = cTargetCity:GetBaseYieldRate(yieldFoodID)
					local foodLoss = foodTotal * 0.2
					
					-- print("Total Food: ", foodTotal)
					-- print("Food Loss: ", foodLoss)
					-- print("Food after effect: ", foodTotal * 0.8)
					
					tableSpiedUponCities[pTargetPlot:GetPlotIndex()] = true
					cTargetCity:SetNumRealBuilding(bSpyMarkerDummy, 1)
					cTargetCity:SetNumRealBuilding(bMinusFoodDummy, 1)
					
					-- Adding Production
					if foodLoss > 0 and cTargetCity:GetProductionTurnsLeft() > 0 then
						cTargetCity:ChangeProduction(foodLoss) -- TODO: No clue how balanced this is, also I'm just assuming this adds this amount rather than setting the production value to this
					end
				end
			end
		end
	end
end

if isRosasArgentinaCivActive then
	Events.SequenceGameInitComplete.Add(MarkCitiesSpiedOnAtGameStart)
	GameEvents.PlayerDoTurn.Add(UpdateWhichCitiesSpiedOn)
end

----------------------------------------------------------------------------------------------------------------------------

print("Argentina Rosas Functions Loaded!")