1. Reading `prevent_destroy` as a backup: it fails the plan while the block is present and stops protecting the resource the moment someone removes the block or drops it from state.
   Symptom: a destroy that was refused for months applies cleanly the first time the module is edited.
2. `create_before_destroy` on a resource with a fixed name: creating the replacement first means both exist at once, so a literal `name = "prod-db"` collides.
   Symptom: the apply fails with an `already exists` error and the original is left in place, half-migrated.
3. `ignore_changes` hiding the drift you wanted to see: an ignored attribute never appears as a diff again, including an out-of-band edit that matters.
   Symptom: a tag or replica count that no plan proposes to restore, discovered by hand during an incident.
4. `replace_triggered_by` pointing at something that changes every run: referencing an attribute that is itself replaced on each apply forces a rebuild every time.
   Symptom: a resource that reports replacement in every plan although nothing in the configuration changed.
