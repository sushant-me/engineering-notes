1. **Removing an element from the middle of a `count` list.** Every later instance is identified by position, so each index shifts by one and Terraform proposes to replace resources that did not change.
   Symptom: deleting a single entry produces a plan containing dozens of destroy-and-create pairs.
2. **Using `for_each` over a list that contains duplicates.** Instance keys must be unique, so repeated values collapse or the plan errors.
   Symptom: fewer instances than list elements, with no warning at the point the list was written.
3. **Migrating a live `count` resource to `for_each`.** Addresses change from `[0]` to `["key"]`, so every object is destroyed unless it is moved first.
   Symptom: a full replacement plan for a change that was meant to be cosmetic.
4. **Deriving `for_each` keys from an attribute that is unknown until apply.** Keys must be known at plan time.
   Symptom: the plan aborts with a message about keys derived from values that cannot be determined until apply.
5. **Referring to instances by index in outputs and modules.** `aws_s3_bucket.logs[0]` breaks the moment the list is reordered, which is the very thing `for_each` was adopted to avoid.
   Symptom: an output changes value or errors after an unrelated insertion elsewhere in the list.
