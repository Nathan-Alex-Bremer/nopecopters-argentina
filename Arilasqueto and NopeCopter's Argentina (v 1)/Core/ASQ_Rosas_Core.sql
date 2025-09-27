
-----

--Leader

INSERT INTO Leaders
		(Type,					Description,						Civilopedia,							CivilopediaTag,					ArtDefineTag,				VictoryCompetitiveness,	WonderCompetitiveness,	MinorCivCompetitiveness,	Boldness,	DiploBalance,	WarmongerHate,	WorkAgainstWillingness,	WorkWithWillingness,	DenounceWillingness,	DoFWillingness,	Loyalty,	Neediness,	Forgiveness,	Chattiness,	Meanness,	PortraitIndex,	IconAtlas)
VALUES	('LEADER_ASQ_ROSAS',		'TXT_KEY_LEADER_ASQ_ROSAS',			'TXT_KEY_LEADER_ASQ_ROSAS_PEDIA',			'TXT_KEY_PEDIA_ASQ_ROSAS','Rosas_Scene.xml',		8,						2,						6,							9,			4,				3,				8,						5,						8,						4,				5,			2,			2,				6,			9,			1,				'ATLAS_ASQ_ROSAS');

-----

INSERT INTO Leader_MajorCivApproachBiases
		(LeaderType,			MajorCivApproachType,			Bias)
VALUES	('LEADER_ASQ_ROSAS',	'MAJOR_CIV_APPROACH_WAR',		8),
		('LEADER_ASQ_ROSAS',	'MAJOR_CIV_APPROACH_HOSTILE',	9),
		('LEADER_ASQ_ROSAS',	'MAJOR_CIV_APPROACH_DECEPTIVE',	7),
		('LEADER_ASQ_ROSAS',	'MAJOR_CIV_APPROACH_GUARDED',	8),
		('LEADER_ASQ_ROSAS',	'MAJOR_CIV_APPROACH_FRIENDLY',	4),
		('LEADER_ASQ_ROSAS',	'MAJOR_CIV_APPROACH_AFRAID',	3),
		('LEADER_ASQ_ROSAS',	'MAJOR_CIV_APPROACH_NEUTRAL',	5);
		
-----

INSERT INTO Leader_MinorCivApproachBiases
		(LeaderType,			MinorCivApproachType,				Bias)
VALUES	('LEADER_ASQ_ROSAS',	'MINOR_CIV_APPROACH_IGNORE',		3),
		('LEADER_ASQ_ROSAS',	'MINOR_CIV_APPROACH_FRIENDLY',		4),
		('LEADER_ASQ_ROSAS',	'MINOR_CIV_APPROACH_PROTECTIVE',	6),
		('LEADER_ASQ_ROSAS',	'MINOR_CIV_APPROACH_CONQUEST',		7),
		('LEADER_ASQ_ROSAS',	'MINOR_CIV_APPROACH_BULLY',			8);
		
-----

INSERT INTO Leader_Flavors
		(LeaderType, 			FlavorType,							Flavor)
VALUES	('LEADER_ASQ_ROSAS',	'FLAVOR_OFFENSE',					10),
		('LEADER_ASQ_ROSAS',	'FLAVOR_DEFENSE',					7),
		('LEADER_ASQ_ROSAS',	'FLAVOR_CITY_DEFENSE',				4),
		('LEADER_ASQ_ROSAS',	'FLAVOR_MILITARY_TRAINING',			6),
		('LEADER_ASQ_ROSAS',	'FLAVOR_RECON',						8),
		('LEADER_ASQ_ROSAS',	'FLAVOR_RANGED',					6),
		('LEADER_ASQ_ROSAS',	'FLAVOR_MOBILE',					5),
		('LEADER_ASQ_ROSAS',	'FLAVOR_NAVAL',						7),
		('LEADER_ASQ_ROSAS',	'FLAVOR_NAVAL_RECON',				2),
		('LEADER_ASQ_ROSAS',	'FLAVOR_NAVAL_GROWTH',				3),
		('LEADER_ASQ_ROSAS',	'FLAVOR_NAVAL_TILE_IMPROVEMENT',	3),
		('LEADER_ASQ_ROSAS',	'FLAVOR_AIR',						6),
		('LEADER_ASQ_ROSAS',	'FLAVOR_EXPANSION',					11),
		('LEADER_ASQ_ROSAS',	'FLAVOR_GROWTH',					9),
		('LEADER_ASQ_ROSAS',	'FLAVOR_TILE_IMPROVEMENT',			4),
		('LEADER_ASQ_ROSAS',	'FLAVOR_INFRASTRUCTURE',			4),
		('LEADER_ASQ_ROSAS',	'FLAVOR_PRODUCTION',				6),
		('LEADER_ASQ_ROSAS',	'FLAVOR_GOLD',						5),
		('LEADER_ASQ_ROSAS',	'FLAVOR_SCIENCE',					7),
		('LEADER_ASQ_ROSAS',	'FLAVOR_CULTURE',					3),
		('LEADER_ASQ_ROSAS',	'FLAVOR_HAPPINESS',					8),
		('LEADER_ASQ_ROSAS',	'FLAVOR_GREAT_PEOPLE',				2),
		('LEADER_ASQ_ROSAS',	'FLAVOR_WONDER',					3),
		('LEADER_ASQ_ROSAS',	'FLAVOR_RELIGION',					3),
		('LEADER_ASQ_ROSAS',	'FLAVOR_DIPLOMACY',					6),
		('LEADER_ASQ_ROSAS',	'FLAVOR_SPACESHIP',					7),
		('LEADER_ASQ_ROSAS',	'FLAVOR_WATER_CONNECTION',			6),
		('LEADER_ASQ_ROSAS',	'FLAVOR_NUKE',						9),
		('LEADER_ASQ_ROSAS',	'FLAVOR_USE_NUKE',					9),
		('LEADER_ASQ_ROSAS',	'FLAVOR_ESPIONAGE',					3),
		('LEADER_ASQ_ROSAS',	'FLAVOR_ANTIAIR',					4),
		('LEADER_ASQ_ROSAS',	'FLAVOR_AIR_CARRIER',				4),
		('LEADER_ASQ_ROSAS',	'FLAVOR_I_LAND_TRADE_ROUTE',		5),
		('LEADER_ASQ_ROSAS',	'FLAVOR_I_SEA_TRADE_ROUTE',			9),
		('LEADER_ASQ_ROSAS',	'FLAVOR_ARCHAEOLOGY',				1),
		('LEADER_ASQ_ROSAS',	'FLAVOR_I_TRADE_ORIGIN',			5),
		('LEADER_ASQ_ROSAS',	'FLAVOR_I_TRADE_DESTINATION',		5),
		('LEADER_ASQ_ROSAS',	'FLAVOR_AIRLIFT',					4);
		
-----

INSERT INTO Traits
		(Type,					Description,				ShortDescription)
VALUES	('TRAIT_ASQ_ROSAS',	'TXT_KEY_TRAIT_ASQ_ROSAS',	'TXT_KEY_TRAIT_ASQ_ROSAS_SHORT');

-----

INSERT INTO Leader_Traits
		(LeaderType,			TraitType)
VALUES	('LEADER_ASQ_ROSAS',	'TRAIT_ASQ_ROSAS');

--Civilization

INSERT INTO Civilizations
		(Type,						Description,							CivilopediaTag,				ShortDescription,						Adjective,								DefaultPlayerColor,		ArtDefineTag,			ArtStyleType,			ArtStyleSuffix,	ArtStylePrefix,		PortraitIndex,	IconAtlas,			AlphaIconAtlas,			MapImage,		DawnOfManQuote,							DawnOfManImage)
SELECT	'CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA',		'TXT_KEY_PEDIA_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SHORT',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_ADJ',	'PLAYERCOLOR_ASQ_ARGENTINA',	'ART_DEF_ASQ_ARGENTINA',		ArtStyleType,		ArtStyleSuffix,	ArtStylePrefix,			0,				'ATLAS_ASQ_ROSAS',	'ALPHA_ASQ_ARGENTINA',		'argieMap.dds',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_DOM',	'rosasDOM.dds'
FROM Civilizations WHERE (Type = 'CIVILIZATION_BRAZIL');

-----


INSERT INTO Civilization_CityNames
		(CivilizationType,				CityName)
VALUES	('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_1'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_2'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_3'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_4'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_5'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_6'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_7'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_8'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_9'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_10'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_11'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_12'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_13'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_14'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_15'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_16'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_17'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_18'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_19'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_20'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_21'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_22'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_23'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_24'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_25'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_26'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_27'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_28'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_29'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_CITY_30')
		;


--==========================================================================================================================	
-- Diplomacy_Responses
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Diplomacy_Responses
		(LeaderType, 					ResponseType, 							 			Response, 																	 	Bias)
VALUES 	('LEADER_ASQ_ROSAS',	'RESPONSE_FIRST_GREETING', 			 			'TXT_KEY_LEADER_ASQ_ROSAS_FIRSTGREETING%', 			 				500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_DEFEATED', 			 			'TXT_KEY_LEADER_ASQ_ROSAS_DEFEATED%', 			 				500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_DOW_GENERIC', 			 			'TXT_KEY_LEADER_ASQ_ROSAS_DOW_GENERIC%', 			 				500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_ATTACKED_HOSTILE', 			 			'TXT_KEY_LEADER_ASQ_ROSAS_ATTACKED_HOSTILE%', 			 				500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_WORK_WITH_US', 			 			'TXT_KEY_LEADER_ASQ_ROSAS_DEC_FRIENDSHIP%', 			 				500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_WORK_AGAINST_SOMEONE', 			 			'TXT_KEY_LEADER_ASQ_ROSAS_DENOUNCE%', 			 				500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_AI_DOF_BACKSTAB', 			 			'TXT_KEY_LEADER_ASQ_ROSAS_DENOUNCE_FRIEND%', 			 				500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_RESPONSE_TO_BEING_DENOUNCED', 'TXT_KEY_LEADER_ASQ_ROSAS_RESPONSE_TO_BEING_DENOUNCED%', 500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_INFLUENTIAL_ON_AI', 'TXT_KEY_LEADER_ASQ_ROSAS_INFLUENTIAL_ON_AI%', 500),
		('LEADER_ASQ_ROSAS',	'RESPONSE_INFLUENTIAL_ON_HUMAN', 'TXT_KEY_LEADER_ASQ_ROSAS_INFLUENTIAL_ON_HUMAN%', 500)
		;

--Units

INSERT INTO Units
		(Type,					Description,					Civilopedia,							Strategy,									Help,									Combat,	Cost,	Moves,	BaseSightRange,	Class,	CombatClass,	Special,	Domain,	DefaultUnitAI,	MilitarySupport,	MilitaryProduction,	Pillage,	Mechanized,	MinAreaSize,	MoveRate,	PortraitIndex,	IconAtlas,			UnitFlagIconOffset,	UnitFlagAtlas,	UnitArtInfo,	XPValueAttack,	XPValueDefense,	CombatLimit,	PrereqTech,	ObsoleteTech)
SELECT	'UNIT_ASQ_ESCOLTA',	'TXT_KEY_UNIT_ASQ_ESCOLTA',	'TXT_KEY_UNIT_ASQ_ESCOLTA_PEDIA',		'TXT_KEY_UNIT_ASQ_ESCOLTA_STRATEGY',		'TXT_KEY_UNIT_ASQ_ESCOLTA_HELP',		Combat,	Cost,	Moves,	BaseSightRange,	Class,	CombatClass,	Special,	Domain,	DefaultUnitAI,	MilitarySupport,	MilitaryProduction,	Pillage,	Mechanized,	MinAreaSize,	MoveRate,	2,				'ATLAS_ASQ_ROSAS',	0,					'ALPHA_ASQ_ESCOLTA',	'ART_DEF_UNIT_ASQ_ESCOLTA',	XPValueAttack,	XPValueDefense,	CombatLimit,	PrereqTech,	ObsoleteTech
FROM Units WHERE (Type = 'UNIT_CAVALRY');

-----

INSERT INTO Unit_ClassUpgrades
		(UnitType,			UnitClassType)
SELECT	'UNIT_ASQ_ESCOLTA',	UnitClassType
FROM Unit_ClassUpgrades WHERE (UnitType = 'UNIT_CAVALRY');

-----

INSERT INTO Unit_Flavors
		(UnitType,
						FlavorType,	Flavor)
SELECT	'UNIT_ASQ_ESCOLTA',	FlavorType,	Flavor + 3
FROM Unit_Flavors WHERE (UnitType = 'UNIT_CAVALRY');

-----

INSERT INTO Unit_FreePromotions 	
		(UnitType, 					PromotionType)
SELECT	'UNIT_ASQ_ESCOLTA', 		PromotionType
FROM Unit_FreePromotions WHERE UnitType = 'UNIT_CAVALRY';

-----

INSERT INTO UnitGameplay2DScripts 	-- Unnecessary?
		(UnitType, 					SelectionSound,	FirstSelectionSound)
SELECT	'UNIT_ASQ_ESCOLTA',		SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_CAVALRY';	

-----

--Buildings

INSERT INTO Buildings
		(Type,						Description,						Civilopedia,										Strategy,										Help,										Cost,	HurryCostModifier,	MinAreaSize,	Happiness,	BuildingClass,	ArtDefineTag,	PrereqTech,	PortraitIndex,	IconAtlas)
SELECT	'BUILDING_ASQ_MAZORCA',	'TXT_KEY_BUILDING_ASQ_MAZORCA',	'TXT_KEY_BUILDING_ASQ_MAZORCA_PEDIA',	'TXT_KEY_BUILDING_ASQ_MAZORCA_STRATEGY',	'TXT_KEY_BUILDING_ASQ_MAZORCA_HELP',	Cost,	HurryCostModifier,	MinAreaSize,	Happiness,	BuildingClass,	ArtDefineTag,	PrereqTech,	3,				'ATLAS_ASQ_ROSAS'
FROM Buildings WHERE (Type = 'BUILDING_CONSTABLE');

-----

INSERT INTO Building_Flavors
		(BuildingType,				FlavorType,	Flavor)
SELECT	'BUILDING_ASQ_MAZORCA',	FlavorType,	Flavor + 5
FROM Building_Flavors WHERE (BuildingType = 'BUILDING_CONSTABLE');

-- Dummy Buildings

INSERT INTO BuildingClasses
        (Type,                                    DefaultBuilding,                     Description)
VALUES  ('BUILDINGCLASS_ASQ_ARGENTINA_SPY_MARKER',  'BUILDING_ASQ_ARGENTINA_SPY_MARKER',    'TXT_KEY_ASQ_ARGENTINA_SPY_MARKER'),
		('BUILDINGCLASS_ASQ_ARGENTINA_MINUSFOOD_DUMMY',  'BUILDING_ASQ_ARGENTINA_MINUSFOOD_DUMMY',    'TXT_KEY_ASQ_ARGENTINA_SPY_MARKER'),
		('BUILDINGCLASS_ASQ_ARGENTINA_CULTURE_DUMMY',  'BUILDING_ASQ_ARGENTINA_CULTURE_DUMMY',    'TXT_KEY_ASQ_ARGENTINA_CULTURE_DUMMY'),
		('BUILDINGCLASS_ASQ_ARGENTINA_EMPTY_SPECIALIST_DUMMY',  'BUILDING_ASQ_ARGENTINA_EMPTY_SPECIALIST_DUMMY',    'TXT_KEY_ASQ_ARGENTINA_EMPTY_SPECIALIST_DUMMY');

INSERT INTO Buildings 	
		(Type, 								BuildingClass, PrereqTech, Cost, SpecialistType, SpecialistCount, FaithCost, UnlockedByBelief, GoldMaintenance,  MinAreaSize, NeverCapture, Description, 								Help, 											Strategy,											Civilopedia, 									ArtDefineTag, PortraitIndex, IconAtlas)
SELECT	'BUILDING_ASQ_MAZORCA',	BuildingClass, PrereqTech, Cost, SpecialistType, SpecialistCount, FaithCost, UnlockedByBelief, GoldMaintenance,	 MinAreaSize, 1, 			  'TXT_KEY_BUILDING_ASQ_MAZORCA', 	'TXT_KEY_BUILDING_ASQ_MAZORCA_HELP', 	'TXT_KEY_BUILDING_ASQ_MAZORCA_STRATEGY',	'TXT_KEY_BUILDING_ASQ_MAZORCA_TEXT',   ArtDefineTag, 3, 			 'ASQ_ARGENTINA_ROSAS_ICON_ATLAS'
FROM Buildings WHERE Type = 'BUILDING_CONSTABULARY';	

INSERT INTO Buildings
(Type,                                        BuildingClass,                            SpecialistCount, GreatWorkCount, Cost, FaithCost, Description,                             Help,                                       NeverCapture)
VALUES    ('BUILDING_ASQ_ARGENTINA_SPY_MARKER', 'BUILDINGCLASS_ASQ_ARGENTINA_SPY_MARKER',     0,               -1,               -1,   -1,       'TXT_KEY_ASQ_ARGENTINA_SPY_MARKER',    'TXT_KEY_ASQ_ARGENTINA_SPY_MARKER_HELP',   1),
		  ('BUILDING_ASQ_ARGENTINA_MINUSFOOD_DUMMY', 'BUILDINGCLASS_ASQ_ARGENTINA_MINUSFOOD_DUMMY',     0,               -1,               -1,   -1,       'TXT_KEY_ASQ_ARGENTINA_SPY_MARKER',    'TXT_KEY_ASQ_ARGENTINA_SPY_MARKER_HELP',   1),
		  ('BUILDING_ASQ_ARGENTINA_CULTURE_DUMMY', 'BUILDINGCLASS_ASQ_ARGENTINA_CULTURE_DUMMY',     0,               -1,               -1,   -1,       'TXT_KEY_ASQ_ARGENTINA_CULTURE_DUMMY',    'TXT_KEY_ASQ_ARGENTINA_CULTURE_DUMMY_HELP',   1);

-- Separated because idk how NeverCapture and ConquestProb on the same building interact
INSERT INTO Buildings
(Type,                                        BuildingClass,                            SpecialistCount, GreatWorkCount, Cost, FaithCost, Description,                             Help,                                       ConquestProb)
VALUES		  ('BUILDING_ASQ_ARGENTINA_EMPTY_SPECIALIST_DUMMY',   'BUILDINGCLASS_ASQ_ARGENTINA_EMPTY_SPECIALIST_DUMMY',       0,               -1,               -1,   -1,       'TXT_KEY_ASQ_ARGENTINA_EMPTY_SPECIALIST_DUMMY',    'TXT_KEY_ASQ_ARGENTINA_EMPTY_SPECIALIST_DUMMY_HELP',   100);
		
		
INSERT INTO Building_YieldModifiers     
        (BuildingType,                     YieldType,        Yield)
VALUES    ('BUILDING_ASQ_ARGENTINA_MINUSFOOD_DUMMY',    'YIELD_FOOD',    -10);

INSERT INTO Building_YieldChanges
		(BuildingType, 				 YieldType, 	Yield)
VALUES	('BUILDING_ASQ_ARGENTINA_CULTURE_DUMMY',	 'YIELD_CULTURE', 	1);

--Defines

INSERT INTO Civilization_FreeUnits 
		(CivilizationType, 					UnitClassType, Count, UnitAIType)
SELECT	'CIVILIZATION_ASQ_ARGENTINA', 	UnitClassType, Count, UnitAIType
FROM Civilization_FreeUnits WHERE CivilizationType = 'CIVILIZATION_BRAZIL';
-----

INSERT INTO Civilization_FreeBuildingClasses 
		(CivilizationType, 					BuildingClassType)
SELECT	'CIVILIZATION_ASQ_ARGENTINA', 	BuildingClassType
FROM Civilization_FreeBuildingClasses WHERE CivilizationType = 'CIVILIZATION_BRAZIL';

-----

INSERT INTO Civilization_FreeTechs 
		(CivilizationType, 					TechType)
SELECT	'CIVILIZATION_ASQ_ARGENTINA', 	TechType
FROM Civilization_FreeTechs WHERE CivilizationType = 'CIVILIZATION_BRAZIL';

-----

INSERT INTO Civilization_Leaders
		(CivilizationType,			LeaderheadType)
VALUES	('CIVILIZATION_ASQ_ARGENTINA',	'LEADER_ASQ_ROSAS');

-----

INSERT INTO Civilization_Religions
		(CivilizationType,			ReligionType)
VALUES	('CIVILIZATION_ASQ_ARGENTINA',	'RELIGION_CHRISTIANITY');

-----

INSERT INTO Civilization_SpyNames
		(CivilizationType,			SpyName)
VALUES	('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_1'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_2'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_3'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_4'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_5'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_6'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_7'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_8'),
		('CIVILIZATION_ASQ_ARGENTINA',	'TXT_KEY_CIVILIZATION_ASQ_ARGENTINA_SPY_9');

-----

INSERT INTO Civilization_UnitClassOverrides
		(CivilizationType,				UnitClassType,					UnitType)
VALUES	('CIVILIZATION_ASQ_ARGENTINA',	'UNITCLASS_CAVALRY',	'UNIT_ASQ_ESCOLTA');

-----

INSERT INTO Civilization_BuildingClassOverrides
		(CivilizationType,				BuildingClassType,			BuildingType)
VALUES	('CIVILIZATION_ASQ_ARGENTINA',	'BUILDINGCLASS_CONSTABLE',	'BUILDING_ASQ_MAZORCA');
