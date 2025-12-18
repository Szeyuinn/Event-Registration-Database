-- ---------------------------------------------------------
-- Function: calc_elapsed_time
-- Calculates elapsed time between two timestamps
--
-- Rules:
--   - Returns NULL if start or end is NULL
--   - Raises an error if start time is after end time
-- ---------------------------------------------------------
CREATE OR REPLACE FUNCTION calc_elapsed_time (
    p_start DATE,
    p_end   DATE
) RETURN INTERVAL DAY TO SECOND IS
    v_seconds NUMBER;
BEGIN
    -- Defensive null check
    IF p_start IS NULL OR p_end IS NULL THEN
        RETURN NULL;
    END IF;

    -- Business rule validation
    IF p_start > p_end THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Start time cannot be later than end time'
        );
    END IF;

    -- Convert date difference (days) to seconds
    v_seconds := (p_end - p_start) * 86400;

    RETURN NUMTODSINTERVAL(v_seconds, 'SECOND');
END calc_elapsed_time;
/
