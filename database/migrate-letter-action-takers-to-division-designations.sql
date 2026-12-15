-- Run once when letter_action_takers currently references top_level_designation.
-- Action By choices come from division_level_designation.
ALTER TABLE `letter_action_takers`
    DROP FOREIGN KEY `fk_letter_action_takers_designation`;

ALTER TABLE `letter_action_takers`
    ADD CONSTRAINT `fk_letter_action_takers_designation`
        FOREIGN KEY (`designation_id`) REFERENCES `division_level_designation` (`id`);
