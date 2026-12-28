-- ----------------------------------------------------------------
-- Madrigosa (24895), Sunwell Plateau: the blue dragon who fights Brutallus
-- (24882) in his intro. ScriptDev3 (boss_brutallus) summons and controls
-- her, but her data was a placeholder: level 1 with 1 health, so she died
-- to his first blows, a minute before her end.
--
-- - Real values as in CMaNGOS: level 73, 424,900 health, no health
--   regeneration (the script leaves her at 0 health when she falls), and
--   the faction "Actor Good", the enemy of Brutallus' "Actor Evil".
-- - Fel Fireball (44844), Encapsulate (44883) and Charge (44884) get their
--   real target. They pointed at a Command Tent (176210) and never went off.
-- - Her EventAI goes: the script casts her spells and moves her.
-- - Her second spawn goes, with the "lies dead" pose that both had: she lay
--   dead in the arena before the intro and flew in lying down.
--
-- Needs the matching ScriptDev3 change to boss_brutallus. Without it she
-- can't land, the Charge that ends the intro stays out, and the two go on
-- fighting each other when the raid arrives.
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
    SET @cOldContent = '004';

    SET @cNewVersion = '22';
    SET @cNewStructure = '09';
    SET @cNewContent = '005';
    SET @cNewDescription = 'Sunwell_Madrigosa';
    SET @cNewComment = 'Sunwell Plateau: real values for Madrigosa (24895) and targets for the spells of Brutallus'' intro';

    SET @cCurResult := (SELECT `description` FROM `db_version` ORDER BY `version` DESC, `structure` DESC, `content` DESC LIMIT 0,1);
    SET @cOldResult := (SELECT `description` FROM `db_version` WHERE `version` = @cOldVersion AND `structure` = @cOldStructure AND `content` = @cOldContent);
    SET @cNewResult := (SELECT `description` FROM `db_version` WHERE `version` = @cNewVersion AND `structure` = @cNewStructure AND `content` = @cNewContent);

    IF (@cCurResult = @cOldResult) THEN
        START TRANSACTION;

        UPDATE `creature_template` SET
            `MinLevel` = 73, `MaxLevel` = 73,
            `FactionAlliance` = 1770, `FactionHorde` = 1770,
            `InhabitType` = 3, `RegenerateStats` = 0, `UnitFlags` = 33600,
            `SpeedWalk` = 2, `SpeedRun` = 2.85714,
            `MinLevelHealth` = 424900, `MaxLevelHealth` = 424900,
            `MinLevelMana` = 3387, `MaxLevelMana` = 3387,
            `MinMeleeDmg` = 226, `MaxMeleeDmg` = 339,
            `MinRangedDmg` = 0, `MaxRangedDmg` = 0,
            `Armor` = 7857, `MeleeAttackPower` = 24,
            `MeleeBaseAttackTime` = 2000, `RangedBaseAttackTime` = 2000,
            `AIName` = ''
        WHERE `Entry` = 24895;

        DELETE FROM `creature_ai_scripts` WHERE `creature_id` = 24895;

        DELETE FROM `creature` WHERE `guid` = 54812 AND `id` = 24895;
        DELETE FROM `creature_template_addon` WHERE `entry` = 24895;

        DELETE FROM `spell_script_target` WHERE `entry` IN (44844, 44883, 44884);
        INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`, `inverseEffectMask`) VALUES
            (44844, 1, 24895, 0),
            (44883, 1, 24882, 0),
            (44884, 1, 24895, 0);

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
