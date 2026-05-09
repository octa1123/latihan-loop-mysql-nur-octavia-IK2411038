DROP PROCEDURE IF EXISTS loop_1_sampai_10;

DELIMITER $$

CREATE PROCEDURE loop_1_sampai_10()
BEGIN
    DECLARE angka INT DEFAULT 1;

    simple_loop: LOOP

        SELECT angka AS hasil;

        SET angka = angka + 1;

        IF angka > 10 THEN
            LEAVE simple_loop;
        END IF;

    END LOOP simple_loop;

END $$

DELIMITER ;

CALL loop_1_sampai_10();

DROP PROCEDURE IF EXISTS while_total_1_20;

DELIMITER $$

CREATE PROCEDURE while_total_1_20()
BEGIN
    DECLARE angka INT DEFAULT 1;
    DECLARE total INT DEFAULT 0;

    WHILE angka <= 20 DO

        SET total = total + angka;
        SET angka = angka + 1;

    END WHILE;

    SELECT total AS total_hasil;

END $$

DELIMITER ;

CALL while_total_1_20();

DROP PROCEDURE IF EXISTS genap_2_20;

DELIMITER $$

CREATE PROCEDURE genap_2_20()
BEGIN
    DECLARE angka INT DEFAULT 2;

    WHILE angka <= 20 DO

        SELECT angka AS bilangan_genap;

        SET angka = angka + 2;

    END WHILE;

END $$

DELIMITER ;

CALL genap_2_20();

DROP PROCEDURE IF EXISTS total_belanja;

DELIMITER $$

CREATE PROCEDURE total_belanja()
BEGIN
    DECLARE total INT DEFAULT 0;

    WHILE total < 500000 DO

        SET total = total + 50000;

        SELECT CONCAT('Total Belanja: Rp', total) AS hasil;

    END WHILE;

END $$

DELIMITER ;

CALL total_belanja();