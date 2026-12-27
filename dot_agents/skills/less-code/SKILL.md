---
name: less-code
description: Use on every coding task, including implementation, bug fixes, refactoring, and review. Prefer less code to maintain. Review touched code for redundancy and remove it whenever safe and in scope.
---

# Less code

Prefer the smallest clear solution that meets the requirements. Count what remains to maintain, not lines in the diff.

**Before adding code**, look for an existing path that already does the job. Can you fix the shared behavior once, remove an exception, or use a built-in instead of adding another branch?

**Before finishing**, review the diff and the paths it replaces. Remove obsolete branches, unused imports and helpers, pass-through wrappers that add no behavior, and state that can be derived directly. Clean up code made redundant by your change, even if you didn't write it.

- Merge duplicates when they encode the same rule and should change together. Keep similar-looking code separate when the rules can diverge.
- Check callers, exports, configuration, and dynamic uses before deleting. If usage is uncertain, flag the candidate rather than guessing.
- Preserve required behavior, public contracts, validation, error handling, accessibility, and meaningful tests. Prefer readable steps to a dense one-liner.
- Run focused checks for the affected behavior. State what you couldn't verify.

Stay within the requested scope. In a review-only task, recommend specific deletions and explain why they're safe instead of editing files.

## Worked examples

Use the reasoning, not the JavaScript syntax. Follow the project's conventions.

### 1. Replace a custom loop with a built-in

```js
// Before
function hasUnread(messages) {
  for (const message of messages) {
    if (!message.read) return true;
  }
  return false;
}

// After
function hasUnread(messages) {
  return messages.some(message => !message.read);
}
```

For a dense array, both stop at the first unread message and return `false` for an empty inbox. Keep the loop if the caller passes a generic iterable without `.some()`.

### 2. Reuse the rule, not just its current implementation

```js
// Before: checkout already calls qualifiesForFreeShipping(cart).
const showFreeShippingBadge = cart.subtotalCents >= 5000;

// After
const showFreeShippingBadge = qualifiesForFreeShipping(cart);
```

If the badge promises what checkout will apply, both should use the same rule. Verify the existing helper's treatment of discounts and exclusions. If the badge advertises a spending target instead, those are different rules. Don't merge them just because both mention $50.

### 3. Remove state that has to be kept in sync

```js
// Before
const [items, setItems] = useState([]);
const [isEmpty, setIsEmpty] = useState(true);
function replaceItems(next) {
  setItems(next);
  setIsEmpty(next.length === 0);
}

// After
const [items, setItems] = useState([]);
const isEmpty = items.length === 0;
```

Update `replaceItems(next)` callers to `setItems(next)` and remove the wrapper. Now clearing the list cannot leave the empty-state message out of sync. Keep a separate loading status if “not fetched yet” differs from “fetched and empty.”

### 4. Delete the old path all the way through

```js
// Before
function exportReport(rows, format) {
  if (format === 'csv') return writeCsv(rows);
  return writeLegacyReport(rows);
}

// After: the legacy format has been explicitly retired
function exportReport(rows) {
  return writeCsv(rows);
}
```

For an internal API, check callers and queued jobs first. Remove the obsolete argument, legacy writer, format selector, and any fixtures used only by that writer. Keep tests for CSV escaping. If external callers can still request the old format, silently returning CSV is a behavior change, not cleanup.

### 5. Reject a shorter rewrite that changes behavior

```js
// Wrong: a deliberate zero becomes 3.
const retries = options.retries || 3;

// Correct when only null and undefined mean “use the default.”
const retries = options.retries ?? 3;
```

Test `0`, a missing value, and a positive value. If `null` is invalid, keep the validation rather than defaulting it away.

### 6. Know when to leave similar code alone

```js
const trialDays = 14;
const refundWindowDays = 14;
```

Don't introduce `DEFAULT_DAYS`. A trial extension should not change the refund policy. Ask: **Would changing one without the other be a bug?** If not, the duplication may be intentional.

## Final review

- What became unnecessary? Trace the old path through callers, imports, configuration, and tests. Remove confirmed leftovers within scope.
- What proves the behavior still works? Check the normal case, a boundary case, and any failure path affected by the deletion.
- Would the next reader have fewer rules to understand, or just fewer lines to read? Undo compression that makes the answer less obvious.

For review-only work, give evidence rather than saying “simplify this.” Example: `src/cart.js:42 — replaceItems only forwards to setItems now. Its two callers pass arrays directly, and it isn't exported. Call setItems at both sites and delete the wrapper.`
