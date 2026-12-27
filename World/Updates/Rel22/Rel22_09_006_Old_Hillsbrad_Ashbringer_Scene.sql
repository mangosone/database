-- ----------------------------------------------------------------
-- The Ashbringer scene in the Southshore inn, Old Hillsbrad Foothills.
--
-- When a player walks into the inn, Commander Mograine shows a dark crystal
-- to the leaders of the Silver Hand, who turn it into the light crystal the
-- Ashbringer will be made of. Chef Jessen then tells everybody to be quiet.
-- ScriptDev3 (npc_commander_mograine, at_southshore_inn) plays the scene.
--
-- - Texts and script bindings.
-- - Mograine's chair and the invisible target of the spells cast on the
--   crystal, neither of which was spawned.
-- - The target had the model of an imp; it gets its invisible one.
-- - Real size of the two crystals (they were 2 and 20 times too large) and
--   the faction that keeps players from using the chair and the strongbox.
-- - Mograine sits, and the group stands where it does in the game.
--
-- Texts, places and values as in the CMaNGOS TBC database (cmangos/tbc-db).
-- ----------------------------------------------------------------
DROP PROCEDURE IF EXISTS `update_mangos`;

DELIMITER $$

CREATE PROCEDURE `update_mangos`()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SHOW ERRORS;
        SELECT '* UPDATE FAILED *' AS `===== Status =====`,
               @cCurResult AS `===== DB is on Version: =====`;
        RESIGNAL;
    END;

    SET @cCurVersion := (SELECT `version` FROM `db_version` ORDER BY `version` DESC, `structure` DESC, `content` DESC LIMIT 0,1);
    SET @cCurStructure := (SELECT `structure` FROM `db_version` ORDER BY `version` DESC, `structure` DESC, `content` DESC LIMIT 0,1);
    SET @cCurContent := (SELECT `content` FROM `db_version` ORDER BY `version` DESC, `structure` DESC, `content` DESC LIMIT 0,1);

    SET @cOldVersion = '22';
    SET @cOldStructure = '09';
    SET @cOldContent = '005';

    SET @cNewVersion = '22';
    SET @cNewStructure = '09';
    SET @cNewContent = '006';
    SET @cNewDescription = 'Old_Hillsbrad_Ashbringer_Scene';
    SET @cNewComment = 'Old Hillsbrad Foothills: the Ashbringer scene in the Southshore inn';

    SET @cCurResult := (SELECT `description` FROM `db_version` ORDER BY `version` DESC, `structure` DESC, `content` DESC LIMIT 0,1);
    SET @cOldResult := (SELECT `description` FROM `db_version` WHERE `version` = @cOldVersion AND `structure` = @cOldStructure AND `content` = @cOldContent);
    SET @cNewResult := (SELECT `description` FROM `db_version` WHERE `version` = @cNewVersion AND `structure` = @cNewStructure AND `content` = @cNewContent);

    IF (@cCurResult = @cOldResult) THEN
        START TRANSACTION;

        DELETE FROM `script_texts` WHERE `entry` BETWEEN -1560103 AND -1560059;
        INSERT INTO `script_texts` (`entry`, `content_default`, `sound`, `type`, `language`, `emote`, `comment`) VALUES
            (-1560059, 'Keep your voices down. There are strangers about...', 0, 0, 0, 1, 'SAY_MOGRAINE_1'),
            (-1560060, 'Brothers and sisters, I have called you here today to discuss the fate of Lordaeron.', 0, 0, 0, 1, 'SAY_MOGRAINE_2'),
            (-1560061, '%s lowers his voice to a whisper.', 0, 2, 0, 0, 'EMOTE_MOGRAINE_WHISPER'),
            (-1560062, 'I hear things... Things that should not be.', 0, 0, 0, 1, 'SAY_MOGRAINE_3'),
            (-1560063, 'The dead rise... Undead, from the frozen northlands. Whole cities have gone missing. I...', 0, 0, 0, 1, 'SAY_MOGRAINE_4'),
            (-1560064, 'I have heard that Northrend is lost...', 0, 0, 0, 274, 'SAY_MOGRAINE_5'),
            (-1560065, 'Gasps can be heard throughout the room.', 0, 2, 0, 0, 'EMOTE_GASPS'),
            (-1560066, 'We must stand at the ready. I have faced undead before. They are ruthless killing machines, devoid of any emotion or compassion.', 0, 0, 0, 1, 'SAY_MOGRAINE_6'),
            (-1560067, '%s nods.', 0, 2, 0, 0, 'EMOTE_TIRION_NODS'),
            (-1560068, 'Aye, I''ve battled them as well. We are ill-prepared as a kingdom to withstand such an assault.', 0, 0, 0, 1, 'SAY_TIRION_1'),
            (-1560069, 'What do you propose, Mograine?', 0, 0, 0, 6, 'SAY_DOAN_1'),
            (-1560070, 'Propose? I propose that we prepare. That we prepare our loved ones, family and friends for the possibility of an undead holocaust.', 0, 0, 0, 6, 'SAY_MOGRAINE_7'),
            (-1560071, 'And there is this...', 0, 0, 0, 1, 'SAY_MOGRAINE_8'),
            (-1560072, '%s unlocks the chest.', 0, 2, 0, 25, 'EMOTE_MOGRAINE_CHEST'),
            (-1560073, 'By the Light! What is it?', 0, 0, 0, 25, 'SAY_ABBENDIS_1'),
            (-1560074, 'I have had this object in my possession for 10 years. Since Blackrock Spire...', 0, 0, 0, 1, 'SAY_MOGRAINE_9'),
            (-1560075, 'I wrested it free from the remains of an orc lieutenant - a dark caster... It is from their homeworld.', 0, 0, 0, 1, 'SAY_MOGRAINE_10'),
            (-1560076, 'Do not get too close. I laid a hand upon it once... Only once and never again. The memories of that day still linger.', 0, 0, 0, 1, 'SAY_MOGRAINE_11'),
            (-1560077, '%s removes the gauntlet from his right arm and shows everyone his mangled hand.', 0, 2, 0, 0, 'EMOTE_MOGRAINE_HAND'),
            (-1560078, 'I surmise that this object is the living embodiment of shadows... darkness... It is a manifestation. It is a void.', 0, 0, 0, 1, 'SAY_MOGRAINE_12'),
            (-1560079, 'I do not see how this evil artifact is relevant to the undead. We must destroy it!', 0, 0, 0, 5, 'SAY_ISILLIEN_1'),
            (-1560080, '%s shakes his head.', 0, 2, 0, 0, 'EMOTE_MOGRAINE_HEAD'),
            (-1560081, 'No, old friend, it is very relevant.', 0, 0, 0, 1, 'SAY_MOGRAINE_13'),
            (-1560082, 'Let me ask you this, brothers and sisters: Can good exist without evil? Can there be light without dark?', 0, 0, 0, 6, 'SAY_MOGRAINE_14'),
            (-1560083, 'And if that answer is no, then could it be possible that because this artifact exists, its polar opposite must also exist?', 0, 0, 0, 25, 'SAY_MOGRAINE_15'),
            (-1560084, 'Could you imagine what the material manifestation of the Light could do against the undead?', 0, 0, 0, 1, 'SAY_MOGRAINE_16'),
            (-1560085, 'Nonsense, Mograine! It must be destroyed!', 0, 0, 0, 5, 'SAY_ISILLIEN_2'),
            (-1560086, 'Shock then silence overtakes the crowd.', 0, 2, 0, 0, 'EMOTE_SHOCK'),
            (-1560087, 'It consumed the Light!', 0, 0, 0, 25, 'SAY_MOGRAINE_17'),
            (-1560088, 'Impossible!', 0, 0, 0, 5, 'SAY_TIRION_2'),
            (-1560089, 'Is... Is it getting lighter? Its coloration... It is changing.', 0, 0, 0, 1, 'SAY_FAIRBANKS_1'),
            (-1560090, 'BY THE LIGHT! Could it be? Could this be it?', 0, 0, 0, 5, 'SAY_MOGRAINE_18'),
            (-1560091, 'I must know... I will know...', 0, 0, 0, 5, 'SAY_MOGRAINE_19'),
            (-1560092, '%s reaches out to touch the light crystal.', 0, 2, 0, 25, 'EMOTE_MOGRAINE_REACH'),
            (-1560093, 'I... It... It is beautiful. What I felt when I touched it... The Light coursed through me and I through it... It healed my spirit.', 0, 0, 0, 1, 'SAY_MOGRAINE_20'),
            (-1560094, 'Your hand! It is healed!', 0, 0, 0, 25, 'SAY_ISILLIEN_3'),
            (-1560095, '%s puts the crystal back inside the chest.', 0, 2, 0, 0, 'EMOTE_MOGRAINE_CLOSE'),
            (-1560096, 'Let us never again speak of this day. Our enemies are many. They need not know we hold such artifacts.', 0, 0, 0, 0, 'SAY_MOGRAINE_21'),
            (-1560097, 'I have seen it... From this blessed crystal we will forge a weapon. This weapon will hold inside it a piece of each of us... And when it is used against undead, it shall cast them down. And in its wake, it will leave only ashes...', 0, 0, 0, 1, 'SAY_MOGRAINE_22'),
            (-1560098, 'The Ashbringer...', 0, 0, 0, 66, 'SAY_THE_ASHBRINGER'),
            (-1560099, 'This is madness! I''ve had enough! ENOUGH!', 0, 0, 0, 5, 'SAY_JESSEN_1'),
            (-1560100, 'EVERYBODY LISTEN UP!', 0, 0, 0, 22, 'SAY_JESSEN_2'),
            (-1560101, 'I''m speakin'' to you too, mister fancy britches Mograine! SHUT YER YAP!', 0, 0, 0, 25, 'SAY_JESSEN_3'),
            (-1560102, 'NOW, everybody in this bar is gonna keep the noise to a minimum or ol'' Jessen is gonna bust out his rollin'' pin and cleaver and go orc on all of ya! IS EVERYONE CLEAR?!!!', 0, 0, 0, 22, 'SAY_JESSEN_4'),
            (-1560103, 'AAAAAAaaaarrrrgh!!!!! SHUT IT!', 0, 0, 0, 15, 'SAY_JESSEN_5');

        DELETE FROM `script_binding` WHERE `ScriptName` IN ('npc_commander_mograine', 'at_southshore_inn');
        INSERT INTO `script_binding` (`type`, `ScriptName`, `bind`, `data`) VALUES
            (0, 'npc_commander_mograine', 20345, 0),
            (3, 'at_southshore_inn', 4498, 0);

        -- the invisible target of the spells, above the table
        UPDATE `creature_template` SET `ModelId1` = 17188, `ModelId3` = 0, `UnitFlags` = 33555200 WHERE `Entry` = 20391;
        DELETE FROM `creature` WHERE `guid` = 84012;
        INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `curhealth`, `MovementType`) VALUES
            (84012, 20391, 560, 3, 1816.784, 1031.313, 12.569, 6.26573, 7200, 0, 8, 0);

        -- Mograine's chair, the strongbox and the crystals
        UPDATE `gameobject_template` SET `faction` = 114 WHERE `entry` IN (184305, 184308);
        UPDATE `gameobject_template` SET `size` = 0.5 WHERE `entry` = 184306;
        UPDATE `gameobject_template` SET `size` = 0.05 WHERE `entry` = 184307;
        DELETE FROM `gameobject` WHERE `guid` = 30409;
        INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
            (30409, 184305, 560, 3, 1818.346, 1031.224, 11.0975, 3.12412, 0, 0, 0.999962, 0.00873464, 7200, 100, 1);

        -- the group around the table, and Chef Jessen
        UPDATE `creature` SET `position_x` = 1818.346, `position_y` = 1031.224, `position_z` = 11.0975, `orientation` = 3.12412 WHERE `guid` = 83685 AND `id` = 20345;
        UPDATE `creature` SET `position_x` = 1819.177, `position_y` = 1032.716, `position_z` = 11.1808, `orientation` = 3.15904 WHERE `guid` = 83686 AND `id` = 20348;
        UPDATE `creature` SET `position_x` = 1816.601, `position_y` = 1027.029, `position_z` = 11.1694, `orientation` = 0.87959 WHERE `guid` = 83689 AND `id` = 20352;
        UPDATE `creature` SET `position_x` = 1815.062, `position_y` = 1031.268, `position_z` = 11.1483, `orientation` = 6.24828 WHERE `guid` = 83690 AND `id` = 20349;
        UPDATE `creature` SET `position_x` = 1814.288, `position_y` = 1030.000, `position_z` = 11.1483, `orientation` = 0.01745 WHERE `guid` = 83691 AND `id` = 20346;
        UPDATE `creature` SET `position_x` = 1814.545, `position_y` = 1032.606, `position_z` = 11.1483, `orientation` = 6.24828 WHERE `guid` = 83692 AND `id` = 20347;
        UPDATE `creature` SET `position_x` = 1816.141, `position_y` = 1006.596, `position_z` = 11.9060, `orientation` = 0.03491 WHERE `guid` = 83695 AND `id` = 20378;

        DELETE FROM `creature_template_addon` WHERE `entry` = 20345;
        INSERT INTO `creature_template_addon` (`entry`, `mount`, `bytes1`, `b2_0_sheath`, `b2_1_flags`, `emote`, `moveflags`, `auras`) VALUES
            (20345, 0, 5, 1, 0, 0, 0, NULL);

        INSERT INTO `db_version` VALUES (@cNewVersion, @cNewStructure,
            @cNewContent, @cNewDescription, @cNewComment);
        SET @cNewResult := (SELECT `description` FROM `db_version`
            WHERE `version` = @cNewVersion AND `structure` = @cNewStructure
              AND `content` = @cNewContent);
        COMMIT;
        SELECT '* UPDATE COMPLETE *' AS `===== Status =====`,
               @cNewResult AS `===== DB is now on Version =====`;
    ELSE
        IF (@cCurResult = @cNewResult) THEN
            SELECT '* UPDATE SKIPPED *' AS `===== Status =====`,
                   @cCurResult AS `===== DB is already on Version =====`;
        ELSEIF (@cCurResult IS NULL) THEN
            SELECT '* UPDATE FAILED *' AS `===== Status =====`,
                   'Unable to locate DB Version Information' AS `============= Error Message =============`;
        ELSE
            SET @cCurOutput = CONCAT(@cCurVersion, '_', @cCurStructure,
                '_', @cCurContent, ' - ', @cCurResult);
            SET @cOldOutput = CONCAT(@cOldVersion, '_', @cOldStructure,
                '_', @cOldContent, ' - ', COALESCE(@cOldResult, 'IS NOT APPLIED'));
            SELECT '* UPDATE SKIPPED *' AS `===== Status =====`,
                   @cOldOutput AS `=== Expected ===`,
                   @cCurOutput AS `===== Found Version =====`;
        END IF;
    END IF;
END $$

DELIMITER ;

CALL update_mangos();
DROP PROCEDURE IF EXISTS `update_mangos`;
