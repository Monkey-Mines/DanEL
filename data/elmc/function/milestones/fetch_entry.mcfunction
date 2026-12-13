$data modify storage elmc:milestones current set from storage elmc:milestones list[$(idx)]
$data modify storage elmc:milestones current.slot set value "$(slot)"
function elmc:milestones/apply_slot with storage elmc:milestones current