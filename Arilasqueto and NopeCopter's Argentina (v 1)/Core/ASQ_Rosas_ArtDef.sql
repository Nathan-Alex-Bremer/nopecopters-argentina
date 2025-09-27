INSERT INTO Colors
		(Type,						Red,	Green,	Blue,	Alpha)
VALUES	('COLOR_ASQ_ARGENTINA_ICON',	round(206.0/255, 3),round(101.0/255, 3),	round(69.0/255, 3), 1),
		('COLOR_ASQ_ARGENTINA_BG',		round(33.0/255, 3),round(19.0/255, 3),		round(58.0/255, 3), 1);

INSERT INTO PlayerColors
		(Type,						PrimaryColor,			SecondaryColor,			TextColor)
VALUES	('PLAYERCOLOR_ASQ_ARGENTINA',	'COLOR_ASQ_ARGENTINA_ICON',	'COLOR_ASQ_ARGENTINA_BG',	'COLOR_PLAYER_WHITE_TEXT');


-----

INSERT INTO IconTextureAtlases
		(Atlas,						IconSize,	Filename,				IconsPerRow,	IconsPerColumn)
VALUES	('ALPHA_ASQ_ARGENTINA',			128,		'argieAlpha128.dds',	1,				1),
		('ALPHA_ASQ_ARGENTINA',			64,			'argieAlpha64.dds',	1,				1),
		('ALPHA_ASQ_ARGENTINA',			48,			'argieAlpha48.dds',	1,				1),
		('ALPHA_ASQ_ARGENTINA',			32,			'argieAlpha32.dds',	1,				1),
		('ALPHA_ASQ_ARGENTINA',			24,			'argieAlpha24.dds',	1,				1),
		('ATLAS_ASQ_ROSAS',			256,		'argieAtlas256.dds',	2,				2),
		('ATLAS_ASQ_ROSAS',			128,		'argieAtlas128.dds',	2,				2),
		('ATLAS_ASQ_ROSAS',			80,			'argieAtlas80.dds',		2,				2),
		('ATLAS_ASQ_ROSAS',			64,			'argieAtlas64.dds',		2,				2),
		('ATLAS_ASQ_ROSAS',			45,			'argieAtlas45.dds',		2,				2),
		('ATLAS_ASQ_ROSAS',			32,			'argieAtlas32.dds',		2,				2),
		('ALPHA_ASQ_ESCOLTA',			32,			'escoltaAlpha32.dds',		1,				1),
		('ALPHA_ASQ_ESCOLTA',			128,		'escoltaAlpha128.dds',	1,				1)
		;

		--------------------------------------------------------------------------------------------------------------------------
		-- ArtDefine_StrategicView
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_StrategicView 
		(StrategicViewType, 			TileType,	Asset)
SELECT	'ART_DEF_UNIT_ASQ_ESCOLTA',	TileType, 	' escoltaAlpha_128.dds'
FROM ArtDefine_StrategicView WHERE StrategicViewType = 'ART_DEF_UNIT_CAVALRY';
------------------------------
-- ArtDefine_UnitInfos
------------------------------			
INSERT INTO ArtDefine_UnitInfos 
		(Type, 								DamageStates,	Formation)
SELECT	'ART_DEF_UNIT_ASQ_ESCOLTA',		DamageStates, 	Formation
FROM ArtDefine_UnitInfos WHERE Type = 'ART_DEF_UNIT_CAVALRY';

INSERT INTO ArtDefine_UnitInfos 
		(Type, 								DamageStates,	Formation)
SELECT	'ART_DEF_UNIT_PG_SANMARTIN_PATRICIOS',		DamageStates, 	'UnFormed'
FROM ArtDefine_UnitInfos WHERE Type = 'ART_DEF_UNIT_RIFLEMAN';

------------------------------
-- ArtDefine_UnitInfoMemberInfos
------------------------------
INSERT INTO ArtDefine_UnitInfoMemberInfos 	
		(UnitInfoType,						UnitMemberInfoType,						NumMembers)
SELECT	'ART_DEF_UNIT_ASQ_ESCOLTA', 		'ART_DEF_UNIT_MEMBER_ASQ_ESCOLTA',	NumMembers
FROM ArtDefine_UnitInfoMemberInfos WHERE UnitInfoType = 'ART_DEF_UNIT_CAVALRY';

------------------------
-- ArtDefine_UnitMemberCombats
------------------------
INSERT INTO ArtDefine_UnitMemberCombats 
		(UnitMemberType,					EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax, TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack, HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance, OnlyTurnInMovementActions, RushAttackFormation)
SELECT	'ART_DEF_UNIT_MEMBER_ASQ_ESCOLTA',	EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax, TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack, HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance, OnlyTurnInMovementActions, RushAttackFormation
FROM ArtDefine_UnitMemberCombats WHERE UnitMemberType = 'ART_DEF_UNIT_MEMBER_CAVALRY';


------------------------
-- ArtDefine_UnitMemberCombatWeapons
------------------------
INSERT INTO ArtDefine_UnitMemberCombatWeapons	
		(UnitMemberType,					"Index", SubIndex, ID, VisKillStrengthMin, VisKillStrengthMax, ProjectileSpeed, ProjectileTurnRateMin, ProjectileTurnRateMax, HitEffect, HitEffectScale, HitRadius, ProjectileChildEffectScale, AreaDamageDelay, ContinuousFire, WaitForEffectCompletion, TargetGround, IsDropped, WeaponTypeTag, WeaponTypeSoundOverrideTag)
SELECT	'ART_DEF_UNIT_MEMBER_ASQ_ESCOLTA',	"Index", SubIndex, ID, VisKillStrengthMin, VisKillStrengthMax, ProjectileSpeed, ProjectileTurnRateMin, ProjectileTurnRateMax, HitEffect, HitEffectScale, HitRadius, ProjectileChildEffectScale, AreaDamageDelay, ContinuousFire, WaitForEffectCompletion, TargetGround, IsDropped, WeaponTypeTag, WeaponTypeSoundOverrideTag
FROM ArtDefine_UnitMemberCombatWeapons WHERE UnitMemberType = 'ART_DEF_UNIT_MEMBER_CAVALRY';

------------------------
-- ArtDefine_UnitMemberInfos
------------------------
INSERT INTO ArtDefine_UnitMemberInfos 	
		(Type, 								Scale,	ZOffset, Domain, Model, 			MaterialTypeTag, MaterialTypeSoundOverrideTag)
SELECT	'ART_DEF_UNIT_MEMBER_ASQ_ESCOLTA',	Scale,	ZOffset, Domain, 'granaderos.fxsxml',	MaterialTypeTag, MaterialTypeSoundOverrideTag
FROM ArtDefine_UnitMemberInfos WHERE Type = 'ART_DEF_UNIT_MEMBER_CAVALRY';

--==========================================================================================================================
-- AUDIO
--==========================================================================================================================	
-- Audio_Sounds
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Audio_Sounds 
		(SoundID, 										Filename, 					LoadType)
VALUES	('SND_LEADER_MUSIC_ASQ_ROSAS_PEACE', 		'SanMartinPeace',	'DynamicResident'),
		('SND_LEADER_MUSIC_ASQ_ROSAS_WAR', 		'SanMartinWar', 		'DynamicResident');		
--------------------------------------------------------------------------------------------------------------------------
-- Audio_2DSounds
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Audio_2DSounds 
		(ScriptID, 										SoundID, 									SoundType, 		TaperSoundtrackVolume,	MinVolume, 	MaxVolume,  IsMusic, Looping)
VALUES	('AS2D_LEADER_MUSIC_ASQ_ROSAS_AMBIENCE', 	'SND_AMBIENCE_COAST_BED', 				'GAME_SFX', 	0.0,					50, 		50, 		0, 		 1),
		('AS2D_LEADER_MUSIC_ASQ_ROSAS_PEACE',		'SND_LEADER_MUSIC_ASQ_ROSAS_PEACE', 	'GAME_MUSIC', 	-1.0,					45, 		100, 		1, 		 0),
		('AS2D_LEADER_MUSIC_ASQ_ROSAS_WAR', 		'SND_LEADER_MUSIC_ASQ_ROSAS_WAR', 		'GAME_MUSIC', 	-1.0,					45, 		100, 		1,		 0);

