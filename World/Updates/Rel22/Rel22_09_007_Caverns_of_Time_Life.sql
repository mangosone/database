-- ----------------------------------------------------------------
-- Life in the Caverns of Time (Tanaris).
--
-- - Time Watchers fly down from the entrance, take a disguise and run into
--   a timeway. Before, sixteen of them floated around one spot each.
-- - Custodians of Time patrol the specimens and examine them.
-- - Nozari and Andormu (the children) have their talk.
-- - The Custodian of Time of the quest The Caverns of Time (10277) walks at
--   her real speed; ScriptDev3 (npc_custodian_of_time) holds the tour.
-- - Specimens that hung in the air or stood in the floor.
--
-- Paths, texts, times and places as in the CMaNGOS TBC database (cmangos/tbc-db).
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
    SET @cOldContent = '006';

    SET @cNewVersion = '22';
    SET @cNewStructure = '09';
    SET @cNewContent = '007';
    SET @cNewDescription = 'Caverns_of_Time_Life';
    SET @cNewComment = 'Caverns of Time: flights of the Time Watchers, patrols, talks and spawn places';

    SET @cCurResult := (SELECT `description` FROM `db_version` ORDER BY `version` DESC, `structure` DESC, `content` DESC LIMIT 0,1);
    SET @cOldResult := (SELECT `description` FROM `db_version` WHERE `version` = @cOldVersion AND `structure` = @cOldStructure AND `content` = @cOldContent);
    SET @cNewResult := (SELECT `description` FROM `db_version` WHERE `version` = @cNewVersion AND `structure` = @cNewStructure AND `content` = @cNewContent);

    IF (@cCurResult = @cOldResult) THEN
        START TRANSACTION;

        -- 1. The Custodian of Time of the quest walks at her real speed and does not stroll around (the tour itself is in ScriptDev3)
        UPDATE `creature_template` SET `SpeedWalk` = 1.6, `MovementType` = 0 WHERE `Entry` = 20129;

        -- 2. Texts
        DELETE FROM `db_script_string` WHERE `entry` BETWEEN 2000006008 AND 2000006021;
        INSERT INTO `db_script_string` (`entry`, `content_default`, `sound`, `type`, `language`, `emote`, `comment`) VALUES
            (2000006008, 'Fascinating. What is it, Andormu?', 0, 0, 0, 6, 'Nozari'),
            (2000006009, 'Something very, very disturbing. We''re starting to see more of them across the timeways.', 0, 0, 0, 1, 'Andormu'),
            (2000006010, 'Hrm, are they tampering with timeways?', 0, 0, 0, 6, 'Nozari'),
            (2000006011, 'Nozari, I''m not talking about a greedy wizard looking to improve his station in life by making a small adjustment to the past.', 0, 0, 0, 274, 'Andormu'),
            (2000006012, 'These beings aren''t giving themselves the winning numbers for the Stormwind lottery, dear.', 0, 0, 0, 1, 'Andormu'),
            (2000006013, 'I hate it when you speak to me in that manner. I am your equal in every way, brother. Remember that the next time you are trapped amidst a temporal vortex, crying for help.', 0, 0, 0, 1, 'Nozari'),
            (2000006014, 'My apologies, Nozari. I have been a bit ''on edge'' as of late. These creatures are attempting to alter the timeways.', 0, 0, 0, 273, 'Andormu'),
            (2000006015, 'You do recall the last time that this occurred, yes? Let us hope that the master need not be involved.', 0, 0, 0, 1, 'Andormu'),
            (2000006016, 'Shall we?', 0, 0, 0, 6, 'Nozari'),
            (2000006017, 'Absolutely not. We must not place ourselves at risk. With the master away, we are all that is in place to keep the stream intact. Others are due to arrive any moment now. Heroes and adventurers from Azeroth...', 0, 0, 0, 1, 'Andormu'),
            (2000006018, '%s nods.', 0, 2, 0, 273, 'Andormu'),
            (2000006019, '%s examines the specimen.', 0, 2, 0, 0, 'Custodian of Time'),
            (2000006020, 'This specimen is fading from existence. Something or someone is altering the timeway.', 0, 0, 0, 1, 'Custodian of Time'),
            (2000006021, 'I can''t get a reading... Something is interfering...', 0, 0, 0, 1, 'Custodian of Time');

        -- 3. Time Watchers: they fly in from above, take a disguise and run into a timeway,
        --    instead of floating around one spot
        DELETE FROM `creature` WHERE `guid` BETWEEN 23426 AND 23434 AND `id` = 19918;
        DELETE FROM `creature_addon` WHERE `guid` BETWEEN 23426 AND 23441;
        DELETE FROM `creature_movement` WHERE `id` BETWEEN 23426 AND 23441;
        INSERT INTO `creature_addon` (`guid`, `mount`, `bytes1`, `b2_0_sheath`, `b2_1_flags`, `emote`, `moveflags`, `auras`) VALUES
            (23435, 0, 0, 1, 16, 0, 1024, NULL),
            (23436, 0, 0, 1, 16, 0, 1024, NULL),
            (23437, 0, 0, 1, 16, 0, 1024, NULL),
            (23438, 0, 0, 1, 16, 0, 1024, NULL),
            (23439, 0, 0, 1, 16, 0, 1024, NULL),
            (23440, 0, 0, 1, 16, 0, 1024, NULL),
            (23441, 0, 0, 1, 16, 0, 1024, NULL);
        UPDATE `creature` SET `position_x` = -8344.99, `position_y` = -4450.33, `position_z` = -91.66, `orientation` = 0, `modelid` = 0, `spawntimesecs` = 30, `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23435 AND `id` = 19918;
        UPDATE `creature` SET `position_x` = -8336.92, `position_y` = -4462.46, `position_z` = -99.65, `orientation` = 0, `modelid` = 0, `spawntimesecs` = 30, `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23436 AND `id` = 19918;
        UPDATE `creature` SET `position_x` = -8332, `position_y` = -4460.77, `position_z` = -98.792, `orientation` = 0, `modelid` = 0, `spawntimesecs` = 30, `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23437 AND `id` = 19918;
        UPDATE `creature` SET `position_x` = -8339.22, `position_y` = -4462.26, `position_z` = -98.895, `orientation` = 0, `modelid` = 0, `spawntimesecs` = 30, `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23438 AND `id` = 19918;
        UPDATE `creature` SET `position_x` = -8344.99, `position_y` = -4450.33, `position_z` = -91.66, `orientation` = 0, `modelid` = 0, `spawntimesecs` = 30, `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23439 AND `id` = 19918;
        UPDATE `creature` SET `position_x` = -8714.62, `position_y` = -4326.74, `position_z` = -60.837, `orientation` = 0, `modelid` = 0, `spawntimesecs` = 30, `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23440 AND `id` = 19918;
        UPDATE `creature` SET `position_x` = -8466.48, `position_y` = -4224.5, `position_z` = -81.562, `orientation` = 0, `modelid` = 0, `spawntimesecs` = 30, `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23441 AND `id` = 19918;
        INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `waittime`, `script_id`, `orientation`) VALUES
            (23435, 1, -8344.99, -4450.33, -91.66, 0, 0, 100),
            (23435, 2, -8345.67, -4449.6, -91.66, 0, 0, 100),
            (23435, 3, -8359.35, -4438.44, -84.528, 0, 0, 100),
            (23435, 4, -8385.38, -4431.86, -93.778, 0, 0, 100),
            (23435, 5, -8408.06, -4420.89, -104.945, 0, 0, 100),
            (23435, 6, -8441.08, -4419.95, -115.667, 0, 0, 100),
            (23435, 7, -8462.37, -4420.85, -124.223, 0, 0, 100),
            (23435, 8, -8505.5, -4417.91, -141.389, 0, 0, 100),
            (23435, 9, -8543.36, -4413.64, -153.973, 0, 0, 100),
            (23435, 10, -8578.37, -4406.43, -162.278, 0, 0, 100),
            (23435, 11, -8617.3, -4398.67, -172.028, 0, 0, 100),
            (23435, 12, -8651.54, -4405.35, -187.8, 5000, 1991804, 100),
            (23436, 1, -8336.92, -4462.46, -99.65, 1000, 1991805, 100),
            (23436, 2, -8345.67, -4449.6, -91.66, 0, 0, 100),
            (23436, 3, -8354.42, -4436.74, -83.67, 0, 0, 100),
            (23436, 4, -8359.87, -4363.26, -125.975, 0, 0, 100),
            (23436, 5, -8355.11, -4333.08, -148.225, 0, 0, 100),
            (23436, 6, -8354.98, -4313.06, -163.92, 0, 0, 100),
            (23436, 7, -8362.49, -4290.73, -179.836, 0, 0, 100),
            (23436, 8, -8375.35, -4257.05, -205.281, 2500, 1991801, 2.35),
            (23436, 9, -8398.71, -4234.42, -207.184, 0, 0, 100),
            (23436, 10, -8416.94, -4226.26, -209.931, 0, 0, 100),
            (23436, 11, -8433.85, -4210.99, -209.975, 0, 0, 100),
            (23436, 12, -8447.32, -4193.27, -211.127, 0, 0, 100),
            (23436, 13, -8447.56, -4159.84, -208.961, 0, 0, 100),
            (23436, 14, -8442.45, -4124.03, -208.592, 0, 0, 100),
            (23436, 15, -8424.84, -4097.41, -208.586, 0, 0, 100),
            (23436, 16, -8405.97, -4077.36, -208.586, 0, 0, 100),
            (23436, 17, -8369.05, -4058.84, -208.311, 0, 0, 100),
            (23436, 18, -8339.43, -4050.1, -207.719, 5000, 1991804, 100),
            (23437, 1, -8332, -4460.77, -98.792, 0, 0, 100),
            (23437, 2, -8345.67, -4449.6, -91.66, 0, 0, 100),
            (23437, 3, -8359.35, -4438.44, -84.528, 0, 0, 100),
            (23437, 4, -8385.38, -4431.86, -93.778, 0, 0, 100),
            (23437, 5, -8408.06, -4420.89, -104.945, 0, 0, 100),
            (23437, 6, -8441.08, -4419.95, -115.667, 0, 0, 100),
            (23437, 7, -8462.37, -4420.85, -124.223, 0, 0, 100),
            (23437, 8, -8505.5, -4417.91, -141.389, 0, 0, 100),
            (23437, 9, -8543.36, -4413.64, -153.973, 0, 0, 100),
            (23437, 10, -8578.37, -4406.43, -162.278, 0, 0, 100),
            (23437, 11, -8617.3, -4398.67, -172.028, 0, 0, 100),
            (23437, 12, -8651.54, -4405.35, -187.8, 5000, 1991804, 100),
            (23438, 1, -8339.22, -4462.26, -98.895, 1000, 1991805, 100),
            (23438, 2, -8345.67, -4449.6, -91.66, 0, 0, 100),
            (23438, 3, -8352.13, -4436.95, -84.425, 0, 0, 100),
            (23438, 4, -8341.38, -4375.6, -110.009, 0, 0, 100),
            (23438, 5, -8357.16, -4300.49, -135.509, 0, 0, 100),
            (23438, 6, -8452.85, -4213.52, -169.314, 0, 0, 100),
            (23438, 7, -8578.65, -4245.91, -169.314, 0, 0, 100),
            (23438, 8, -8593.61, -4332.43, -172.62, 0, 0, 100),
            (23438, 9, -8532.17, -4405.24, -186.592, 0, 0, 100),
            (23438, 10, -8453.47, -4416.55, -202.148, 0, 0, 100),
            (23438, 11, -8408.37, -4412.03, -210.759, 2500, 1991803, 0.08),
            (23438, 12, -8376.56, -4393.6, -207.944, 0, 0, 100),
            (23438, 13, -8344.07, -4375.34, -206.403, 0, 0, 100),
            (23438, 14, -8317.79, -4362.93, -209.847, 0, 0, 100),
            (23438, 15, -8297.43, -4357.04, -207.528, 0, 0, 100),
            (23438, 16, -8251.5, -4344.58, -206.164, 0, 0, 100),
            (23438, 17, -8229.64, -4339.97, -201.262, 0, 0, 100),
            (23438, 18, -8218.43, -4325.09, -198.806, 0, 0, 100),
            (23438, 19, -8195.75, -4287.91, -191.213, 0, 0, 100),
            (23438, 20, -8186.09, -4258.09, -183.413, 0, 0, 100),
            (23438, 21, -8186.15, -4239.24, -179.062, 0, 0, 100),
            (23438, 22, -8184.12, -4201.08, -172.367, 0, 0, 100),
            (23438, 23, -8173.98, -4179.92, -166.878, 0, 0, 100),
            (23438, 24, -8167.48, -4164.84, -164.728, 5000, 1991804, 100),
            (23439, 1, -8344.99, -4450.33, -91.66, 1000, 1991805, 100),
            (23439, 2, -8345.67, -4449.6, -91.66, 0, 0, 100),
            (23439, 3, -8352.72, -4436.7, -82.435, 0, 0, 100),
            (23439, 4, -8360.69, -4405.6, -101.907, 0, 0, 100),
            (23439, 5, -8367.11, -4379.51, -115.602, 0, 0, 100),
            (23439, 6, -8372.08, -4331.29, -128.935, 0, 0, 100),
            (23439, 7, -8375.42, -4288.26, -128.935, 0, 0, 100),
            (23439, 8, -8396.82, -4257.06, -128.935, 0, 0, 100),
            (23439, 9, -8434.11, -4227.78, -128.102, 0, 0, 100),
            (23439, 10, -8476.55, -4211.47, -128.935, 0, 0, 100),
            (23439, 11, -8540.32, -4222.93, -149.435, 0, 0, 100),
            (23439, 12, -8571.53, -4233.98, -186.879, 0, 0, 100),
            (23439, 13, -8600.24, -4239.96, -209.741, 2500, 1991802, 3.35),
            (23439, 14, -8657.85, -4256.19, -209.717, 0, 0, 100),
            (23439, 15, -8683.26, -4244.83, -209.514, 0, 0, 100),
            (23439, 16, -8707.05, -4232.22, -209.501, 0, 0, 100),
            (23439, 17, -8735.11, -4211.69, -209.501, 0, 0, 100),
            (23439, 18, -8748.09, -4201.26, -209.501, 5000, 1991804, 100),
            (23440, 1, -8714.62, -4326.74, -60.837, 0, 0, 100),
            (23440, 2, -8713.64, -4326.54, -60.837, 0, 0, 100),
            (23440, 3, -8699.7, -4323.79, -49.466, 0, 0, 100),
            (23440, 4, -8662.25, -4326.16, -58.911, 0, 0, 100),
            (23440, 5, -8632.87, -4321.09, -69.327, 0, 0, 100),
            (23440, 6, -8606.59, -4315.76, -85.077, 0, 0, 100),
            (23440, 7, -8585.15, -4300.95, -98.05, 0, 0, 100),
            (23440, 8, -8540.39, -4259.45, -113.355, 0, 0, 100),
            (23440, 9, -8507.98, -4240.05, -121.938, 0, 0, 100),
            (23440, 10, -8460.99, -4236.29, -130.494, 0, 0, 100),
            (23440, 11, -8429.02, -4255.67, -130.8, 0, 0, 100),
            (23440, 12, -8410.48, -4288.9, -128.383, 0, 0, 100),
            (23440, 13, -8395.82, -4345.37, -130.8, 0, 0, 100),
            (23440, 14, -8418.61, -4385.14, -135.827, 0, 0, 100),
            (23440, 15, -8459.28, -4394.42, -137.161, 0, 0, 100),
            (23440, 16, -8489.92, -4391.63, -138.077, 0, 0, 100),
            (23440, 17, -8521.31, -4381.44, -141.022, 0, 0, 100),
            (23440, 18, -8548.51, -4354.83, -143.494, 0, 0, 100),
            (23440, 19, -8567.58, -4328.02, -146.633, 0, 0, 100),
            (23440, 20, -8557.87, -4290.71, -148.855, 0, 0, 100),
            (23440, 21, -8478.62, -4249.15, -154.803, 0, 0, 100),
            (23440, 22, -8444.95, -4260, -153.137, 0, 0, 100),
            (23440, 23, -8434.6, -4288.78, -150.72, 0, 0, 100),
            (23440, 24, -8444.23, -4330.67, -144.581, 0, 0, 100),
            (23440, 25, -8498.27, -4372.21, -144.053, 0, 0, 100),
            (23440, 26, -8541.46, -4354.25, -152.664, 0, 0, 100),
            (23440, 27, -8553.68, -4309.02, -157.387, 0, 0, 100),
            (23440, 28, -8545.23, -4288.31, -153.914, 0, 0, 100),
            (23440, 29, -8522.15, -4279.53, -150.442, 0, 0, 100),
            (23440, 30, -8449.09, -4252.85, -129.803, 0, 0, 100),
            (23440, 31, -8416.66, -4232.99, -108.053, 0, 0, 100),
            (23440, 32, -8389.26, -4209.61, -87.053, 0, 0, 100),
            (23440, 33, -8365.47, -4195.32, -70.15, 0, 0, 100),
            (23440, 34, -8333.33, -4169.05, -85.8, 5000, 1991804, 100),
            (23441, 1, -8466.48, -4224.5, -81.562, 0, 0, 100),
            (23441, 2, -8410.57, -4253.24, -81.562, 0, 0, 100),
            (23441, 3, -8380.05, -4284.76, -81.562, 0, 0, 100),
            (23441, 4, -8376.71, -4319.38, -81.562, 0, 0, 100),
            (23441, 5, -8379.72, -4351.7, -81.562, 0, 0, 100),
            (23441, 6, -8402.21, -4385.29, -81.562, 0, 0, 100),
            (23441, 7, -8418.7, -4405.96, -81.562, 0, 0, 100),
            (23441, 8, -8439.09, -4415.89, -81.562, 0, 0, 100),
            (23441, 9, -8470.39, -4417.47, -81.562, 0, 0, 100),
            (23441, 10, -8491.34, -4416.5, -81.562, 0, 0, 100),
            (23441, 11, -8502.54, -4415.05, -81.562, 0, 0, 100),
            (23441, 12, -8536.69, -4390.2, -81.562, 0, 0, 100),
            (23441, 13, -8566.37, -4354.71, -81.562, 0, 0, 100),
            (23441, 14, -8579.11, -4321.42, -81.562, 0, 0, 100),
            (23441, 15, -8552.4, -4233.02, -81.562, 0, 0, 100),
            (23441, 16, -8507.96, -4224.71, -81.562, 0, 0, 100);
        DELETE FROM `db_scripts` WHERE `script_type` = 3 AND `id` IN (1991801, 1991802, 1991803, 1991804, 1991805);
        INSERT INTO `db_scripts` (`script_type`, `id`, `delay`, `command`, `datalong`, `datalong2`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `comments`) VALUES
            (3, 1991801, 0, 59, 0, 0, 0, 0, 0, 0, 0, 'Time Watcher - land'),
            (3, 1991801, 0, 25, 1, 0, 0, 0, 0, 0, 0, 'Time Watcher - run'),
            (3, 1991801, 2, 15, 34699, 0, 0, 0, 0, 0, 0, 'Time Watcher - disguise: Lordaeron Watchman'),
            (3, 1991802, 0, 59, 0, 0, 0, 0, 0, 0, 0, 'Time Watcher - land'),
            (3, 1991802, 0, 25, 1, 0, 0, 0, 0, 0, 0, 'Time Watcher - run'),
            (3, 1991802, 2, 23, 20075, 0, 0, 0, 0, 0, 0, 'Time Watcher - disguise: Darkwater Crocolisk'),
            (3, 1991803, 0, 59, 0, 0, 0, 0, 0, 0, 0, 'Time Watcher - land'),
            (3, 1991803, 0, 25, 1, 0, 0, 0, 0, 0, 0, 'Time Watcher - run'),
            (3, 1991803, 2, 15, 34702, 0, 0, 0, 0, 0, 0, 'Time Watcher - disguise: Night Elf Wisp'),
            (3, 1991804, 0, 18, 0, 0, 0, 0, 0, 0, 0, 'Time Watcher - gone into the timeway'),
            (3, 1991805, 0, 59, 1, 0, 0, 0, 0, 0, 0, 'Time Watcher - fly'),
            (3, 1991805, 0, 23, 0, 0, 0, 0, 0, 0, 0, 'Time Watcher - own look again');

        -- 4. Custodians of Time: two patrol the specimens of Old Hillsbrad and examine them,
        --    one analyses the crocolisk at the Black Morass
        DELETE FROM `creature` WHERE `guid` = 152702;
        INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `DeathState`, `MovementType`)
            SELECT 152702, `id`, `map`, `spawnMask`, 0, `equipment_id`, -8425.29, -4193.42, -207.737, 2.457, `spawntimesecs`, 0, 0, `curhealth`, `curmana`, 0, 0 FROM `creature` WHERE `guid` = 23459;
        DELETE FROM `creature_linking` WHERE `guid` = 152702;
        INSERT INTO `creature_linking` (`guid`, `master_guid`, `flag`) VALUES (152702, 23459, 512);
        UPDATE `creature` SET `position_x` = -8426.98, `position_y` = -4192.09, `position_z` = -208.054, `orientation` = 2.457, `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23459;
        UPDATE `creature` SET `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23462;
        UPDATE `creature_addon` SET `emote` = 69 WHERE `guid` = 23462;
        DELETE FROM `creature_movement` WHERE `id` IN (23459, 23462);
        INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `waittime`, `script_id`, `orientation`) VALUES
            (23459, 1, -8426.98, -4192.09, -208.054, 0, 0, 100),
            (23459, 2, -8432.61, -4181.58, -208.578, 0, 0, 100),
            (23459, 3, -8432.75, -4170.22, -207.804, 0, 0, 100),
            (23459, 4, -8435.38, -4157.08, -207.857, 0, 0, 100),
            (23459, 5, -8438.08, -4143.07, -208.068, 0, 0, 100),
            (23459, 6, -8440.17, -4133.51, -208.593, 0, 0, 100),
            (23459, 7, -8436.33, -4118.63, -208.584, 0, 0, 100),
            (23459, 8, -8428.03, -4112.09, -208.429, 0, 0, 100),
            (23459, 9, -8415.84, -4100.21, -207.997, 0, 0, 100),
            (23459, 10, -8408.47, -4091.94, -208.178, 0, 0, 100),
            (23459, 11, -8401.16, -4080.58, -208.584, 0, 0, 100),
            (23459, 12, -8407.81, -4061.77, -208.584, 0, 0, 100),
            (23459, 13, -8407.81, -4061.77, -208.584, 9000, 1995002, 1.71),
            (23459, 14, -8401.16, -4080.58, -208.584, 0, 0, 100),
            (23459, 15, -8396.07, -4068.65, -208.584, 0, 0, 100),
            (23459, 16, -8389.15, -4068.62, -208.584, 0, 0, 100),
            (23459, 17, -8376.79, -4072.12, -208.226, 0, 0, 100),
            (23459, 18, -8370.18, -4062.46, -208.423, 0, 0, 100),
            (23459, 19, -8376.12, -4052.04, -208.379, 0, 0, 100),
            (23459, 20, -8384.82, -4051.53, -208.512, 0, 0, 100),
            (23459, 21, -8401.64, -4053.55, -208.584, 0, 0, 100),
            (23459, 22, -8418.4, -4071.68, -208.584, 0, 0, 100),
            (23459, 23, -8433.01, -4079.63, -208.584, 0, 0, 100),
            (23459, 24, -8446.71, -4091.16, -208.585, 0, 0, 100),
            (23459, 25, -8453.69, -4108.54, -208.587, 0, 0, 100),
            (23459, 26, -8460.12, -4121.12, -208.588, 0, 0, 100),
            (23459, 27, -8456.66, -4132.47, -208.592, 0, 0, 100),
            (23459, 28, -8454.26, -4146, -208.723, 0, 0, 100),
            (23459, 29, -8454.92, -4170.75, -210.529, 0, 0, 100),
            (23459, 30, -8458.02, -4185.09, -212.408, 0, 0, 100),
            (23459, 31, -8460.35, -4190.1, -212.929, 0, 0, 100),
            (23459, 32, -8463.82, -4186.78, -213.662, 9000, 1995002, 100),
            (23459, 33, -8454.92, -4170.75, -210.529, 0, 0, 100),
            (23459, 34, -8454.26, -4146, -208.723, 0, 0, 100),
            (23459, 35, -8456.66, -4132.47, -208.592, 0, 0, 100),
            (23459, 36, -8460.12, -4121.12, -208.588, 0, 0, 100),
            (23459, 37, -8453.69, -4108.54, -208.587, 0, 0, 100),
            (23459, 38, -8446.71, -4091.16, -208.585, 0, 0, 100),
            (23459, 39, -8433.01, -4079.63, -208.584, 0, 0, 100),
            (23459, 40, -8418.4, -4071.68, -208.584, 0, 0, 100),
            (23459, 41, -8401.76, -4053.57, -208.571, 0, 0, 100),
            (23459, 42, -8384.82, -4051.53, -208.512, 0, 0, 100),
            (23459, 43, -8376.12, -4052.04, -208.379, 0, 0, 100),
            (23459, 44, -8370.18, -4062.46, -208.423, 0, 0, 100),
            (23459, 45, -8376.79, -4072.12, -208.226, 0, 0, 100),
            (23459, 46, -8389.15, -4068.62, -208.584, 0, 0, 100),
            (23459, 47, -8396.07, -4068.65, -208.584, 0, 0, 100),
            (23459, 48, -8401.16, -4080.58, -208.584, 0, 0, 100),
            (23459, 49, -8408.47, -4091.94, -208.178, 0, 0, 100),
            (23459, 50, -8415.84, -4100.21, -207.997, 0, 0, 100),
            (23459, 51, -8428.03, -4112.09, -208.429, 0, 0, 100),
            (23459, 52, -8436.33, -4118.63, -208.584, 0, 0, 100),
            (23459, 53, -8440.17, -4133.51, -208.593, 0, 0, 100),
            (23459, 54, -8438.08, -4143.07, -208.068, 0, 0, 100),
            (23459, 55, -8435.38, -4157.08, -207.857, 0, 0, 100),
            (23459, 56, -8432.75, -4170.22, -207.804, 0, 0, 100),
            (23459, 57, -8432.61, -4181.58, -208.578, 0, 0, 100),
            (23459, 58, -8426.98, -4192.09, -208.054, 0, 0, 100),
            (23462, 1, -8706.25, -4264.19, -209.417, 5000, 1995001, 4.015);
        DELETE FROM `db_scripts` WHERE `script_type` = 3 AND `id` IN (1995001, 1995002);
        INSERT INTO `db_scripts` (`script_type`, `id`, `delay`, `command`, `datalong`, `datalong2`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `comments`) VALUES
            (3, 1995001, 0, 15, 34786, 0, 20026, 10, 1, 0, 0, 'Custodian of Time - Temporal Analysis on the crocolisk'),
            (3, 1995002, 2, 0, 0, 0, 0, 0, 0, 2000006019, 0, 'Custodian of Time - examines the specimen'),
            (3, 1995002, 3, 15, 34786, 0, 20053, 10, 1, 0, 0, 'Custodian of Time - Temporal Analysis on the sentry'),
            (3, 1995002, 7, 0, 0, 0, 0, 0, 0, 2000006021, 2000006020, 'Custodian of Time - one of two findings');

        -- 5. The children Nozari and Andormu talk about the Infinite Dragonflight every three minutes
        UPDATE `creature` SET `spawndist` = 0, `MovementType` = 2 WHERE `guid` = 23451;
        DELETE FROM `creature_movement` WHERE `id` = 23451;
        INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `waittime`, `script_id`, `orientation`) VALUES
            (23451, 1, -8591.2, -4197.22, -208.877, 180000, 1993301, 2.217);
        DELETE FROM `db_scripts` WHERE `script_type` = 3 AND `id` = 1993301;
        INSERT INTO `db_scripts` (`script_type`, `id`, `delay`, `command`, `datalong`, `datalong2`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `comments`) VALUES
            (3, 1993301, 0, 0, 0, 0, 0, 0, 0, 2000006008, 0, 'Nozari'),
            (3, 1993301, 4, 0, 0, 0, 19932, 10, 0, 2000006009, 0, 'Andormu'),
            (3, 1993301, 10, 0, 0, 0, 0, 0, 0, 2000006010, 0, 'Nozari'),
            (3, 1993301, 14, 0, 0, 0, 19932, 10, 0, 2000006011, 0, 'Andormu'),
            (3, 1993301, 21, 0, 0, 0, 19932, 10, 0, 2000006012, 0, 'Andormu'),
            (3, 1993301, 26, 0, 0, 0, 0, 0, 0, 2000006013, 0, 'Nozari'),
            (3, 1993301, 34, 0, 0, 0, 19932, 10, 0, 2000006014, 0, 'Andormu'),
            (3, 1993301, 39, 0, 0, 0, 19932, 10, 0, 2000006015, 0, 'Andormu'),
            (3, 1993301, 45, 0, 0, 0, 0, 0, 0, 2000006016, 0, 'Nozari'),
            (3, 1993301, 49, 0, 0, 0, 19932, 10, 0, 2000006017, 0, 'Andormu'),
            (3, 1993301, 60, 0, 0, 0, 19932, 10, 0, 2000006018, 0, 'Andormu');

        -- 6. Creatures that stood in the air, in the floor or inside each other
        UPDATE `creature` SET `position_x` = -8465.31, `position_y` = -4185.42, `position_z` = -213.631, `orientation` = 0.816 WHERE `guid` = 23078 AND `id` = 20053;
        UPDATE `creature` SET `position_x` = -8492.49, `position_y` = -4169.06, `position_z` = -169.986, `orientation` = 4.468 WHERE `guid` = 23085 AND `id` = 20054;
        UPDATE `creature` SET `position_x` = -8411.63, `position_y` = -4062.08, `position_z` = -208.394, `orientation` = 3.776 WHERE `guid` = 23086 AND `id` = 20054;
        UPDATE `creature` SET `position_x` = -8462.26, `position_y` = -4182.17, `position_z` = -213.033, `orientation` = 0.816 WHERE `guid` = 23087 AND `id` = 20054;
        UPDATE `creature` SET `position_x` = -8509.79, `position_y` = -4193.57, `position_z` = -210.547, `orientation` = 1.012 WHERE `guid` = 23088 AND `id` = 20055;
        UPDATE `creature` SET `position_x` = -8505.6, `position_y` = -4191.92, `position_z` = -210.327, `orientation` = 2.74 WHERE `guid` = 23091 AND `id` = 20055;
        UPDATE `creature` SET `position_x` = -8460.15, `position_y` = -4143.46, `position_z` = -208.314, `orientation` = 2.95 WHERE `guid` = 23092 AND `id` = 20055;
        UPDATE `creature` SET `position_x` = -8464.26, `position_y` = -4138.23, `position_z` = -208.146, `orientation` = 4.922 WHERE `guid` = 23096 AND `id` = 20055;
        UPDATE `creature` SET `position_x` = -8430.32, `position_y` = -4169.39, `position_z` = -206.804, `orientation` = 0 WHERE `guid` = 23097 AND `id` = 20055;
        UPDATE `creature` SET `position_x` = -8344.13, `position_y` = -4397.52, `position_z` = -202.945, `orientation` = 2.688 WHERE `guid` = 23216 AND `id` = 20069;
        UPDATE `creature` SET `position_x` = -8334.61, `position_y` = -4297.44, `position_z` = -203.847, `orientation` = 3.979 WHERE `guid` = 23217 AND `id` = 20069;
        UPDATE `creature` SET `position_x` = -8240.77, `position_y` = -4325.27, `position_z` = -201.165, `orientation` = 4.328 WHERE `guid` = 23219 AND `id` = 20069;
        UPDATE `creature` SET `position_x` = -8220.53, `position_y` = -4307.64, `position_z` = -199.28, `orientation` = 1.815 WHERE `guid` = 23221 AND `id` = 20069;
        UPDATE `creature` SET `position_x` = -8175, `position_y` = -4238.97, `position_z` = -177.314, `orientation` = 2.618 WHERE `guid` = 23223 AND `id` = 20069;
        UPDATE `creature` SET `position_x` = -8289.03, `position_y` = -4327.12, `position_z` = -206.86, `orientation` = 5.812 WHERE `guid` = 23225 AND `id` = 20069;
        UPDATE `creature` SET `position_x` = -8196.2, `position_y` = -4236.01, `position_z` = -177.776, `orientation` = 4.73 WHERE `guid` = 23228 AND `id` = 20069;
        UPDATE `creature` SET `position_x` = -8371.93, `position_y` = -4250.21, `position_z` = -203.912, `orientation` = 4.154 WHERE `guid` = 23284 AND `id` = 20130;
        UPDATE `creature` SET `position_x` = -8558.78, `position_y` = -4356.28, `position_z` = -216.189, `orientation` = 3.962 WHERE `guid` = 23469 AND `id` = 19951;
        UPDATE `creature` SET `position_x` = -8600.14, `position_y` = -4190.71, `position_z` = -208.195, `orientation` = 6.021 WHERE `guid` = 23597 AND `id` = 19959;
        UPDATE `creature` SET `position_x` = -8701.22, `position_y` = -4299.8, `position_z` = -178.101, `orientation` = 4.503 WHERE `guid` = 22785 AND `id` = 20027;
        UPDATE `creature` SET `position_x` = -8479.39, `position_y` = -4627.54, `position_z` = -204.7, `orientation` = 4.869 WHERE `guid` = 23258 AND `id` = 20082;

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
