-- Trigger: trg_participation_set_elapsed
-- Automatically calculates elapsed time on insert/update
CREATE OR REPLACE TRIGGER trg_participation_set_elapsed
BEFORE INSERT OR UPDATE ON participation
FOR EACH ROW
BEGIN
    :NEW.elapsed_time :=
        calc_elapsed_time(
            :NEW.start_time,
            :NEW.end_time
        );
END trg_participation_set_elapsed;
/
