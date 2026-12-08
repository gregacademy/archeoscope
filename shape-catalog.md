# Shape Catalog — Boundary and Model Recognition

> *What this file is for:* a recognition index for boundary and model shapes in a proposed design and in an existing system. Each entry pairs the most common and most damaging anti-shape with the most general and most adaptable positive shape.
>
> This is not a rule set. The boundary and model rules live in `strategic-ddd-outline.md` §2.2–§2.5 and §3.3. The code and structure shapes are recognition aids, not boundary rules. Each entry adds a signature and points to its source. If an entry adds no signature beyond its source sentence, remove it.
>
> The boundary shapes test where one model and one language apply. The model shapes test whether the model carries its language and rules. The code and structure shapes test whether the implementation keeps those conditions.
>
> The catalog is language-neutral. The ledger routes to the language surface for the project's stack. PHP is the first surface.

## How to use

**Design mode.** Ask: will this proposal produce the anti-shape? Read the signature, not the label. A positive shape is not a pattern name; it is the form that keeps the boundary honest.

**As-is mode.** Ask: does the existing system already show the anti-shape? The signature names the evidence: language, code, data, organization, or history.

A shape is a prompt to look for evidence. It is not a verdict. The boundary and model rule stays in the outline; the code shapes are recognition aids.

The `Group` column names the layer: boundary, model, structure, evidence, or transition. Read the group before the signature; a model shape is not a boundary failure by itself.

**Language surface.** The catalog is language-neutral. The ledger routes to the surface for the project's stack. A missing surface is not a missing shape; it is a pending rendering.

## Shape index

| # | Shape | Group | Question | Mode | PHP surface |
|---|---|---|---|---|---|
| 1 | `UnitOrSeam` | boundary | Is the boundary a technical unit, or a language seam? | both | first batch |
| 2 | `EarnedOrEmpty` | boundary | Does the region hold a rule of its own? | both | pending |
| 3 | `RealOrNominal` | boundary | Does crossing the boundary cost translation? | both | pending |
| 4 | `OneMeaningOrFused` | boundary | Does one term carry one meaning? | both | first batch |
| 5 | `OneOwnerOrShared` | boundary | Does one owner hold decision rights? | both | pending |
| 6 | `OneOutcomeOrDrift` | boundary | Does the context produce one outcome? | both | pending |
| 7 | `LogicInView` | model | Does the view decide, or does it render a decision? | both | first batch |
| 8 | `OneTruthOrCopies` | model | Is there one writer and one source per fact? | both | first batch |
| 9 | `ContractOrSharedArtifact` | boundary | Is the integration an explicit contract? | both | first batch |
| 10 | `SparseCutOrTangle` | structure | Do dependencies point one way? | both | first batch |
| 11 | `EvidenceOrLabel` | evidence | Does the pattern label follow the evidence? | as-is + design review | pending |
| 12 | `MudOrSize` | evidence | Is the region mud by boundary failure, or just large? | both | pending |
| 13 | `ObservedOrAsserted` | evidence | Is the map claim grounded? | as-is | pending |
| 14 | `SliceOrRewrite` | transition | Is the change incremental? | both | first batch |
| 15 | `PrimitiveOrValue` | model | Does the type carry the meaning, or is it a raw primitive? | both | second batch |
| 16 | `RecordOrModel` | model | Is the object a record, or does it carry the rule? | both | second batch |
| 17 | `GodOrSliced` | structure | Is one object one responsibility, or all responsibilities? | both | second batch |

## Boundary, evidence, and change shapes

### 1. UnitOrSeam

**Question:** Is the boundary a technical unit, or a language seam?

**Anti:** A service, repository, team, or size target is called a context; the model is never tested.
**Positive:** The term and its rule locate the seam; the unit aligns afterward.

**Signature:** a namespace or module named after a deployment unit holds terms from several business outcomes; a boundary drawn from the org chart or the repository layout.
**Source:** outline §2.4.
**Mode:** both.
**PHP surface:** first batch.
**Confuse:** a unit that genuinely aligns with a context. Alignment is not proof; test the language first.

### 2. EarnedOrEmpty

**Question:** Does the region hold a rule of its own?

**Anti:** A region has no invariant of its own; its language is a subset of a neighbour; its rules only pass through.
**Positive:** The region holds a rule that changes an outcome; the crossing earns its keep.

**Signature:** a service or namespace that only delegates; a model with no rule that another context does not already own.
**Source:** outline §2.5 ("too small").
**Mode:** both.
**PHP surface:** pending.
**Confuse:** a thin context that translates a real external model. Translation is a rule.

### 3. RealOrNominal

**Question:** Does crossing the boundary cost translation?

**Anti:** Two regions share one model but stay apart for organizational or architectural reasons; nothing crosses.
**Positive:** Crossing the boundary costs translation; or the separation is a recorded governance choice (Separate Ways, Conformist).

**Signature:** two contexts with the same types, the same field names, and no translator; a boundary that exists only in the diagram.
**Source:** outline §2.5.
**Mode:** both.
**PHP surface:** pending.
**Confuse:** Separate Ways and Conformist are recorded choices, not nominal boundaries.

### 4. OneMeaningOrFused

**Question:** Does one term carry one meaning?

**Anti:** One term carries two meanings inside one region, and one rule reads both.
**Positive:** One term has one meaning per context; translation sits at the edge.

**Signature:** a union type or two properties with the same name; one method that reads both meanings; a glossary entry with two definitions.
**Source:** outline §2.5 (identity).
**Mode:** both.
**PHP surface:** first batch.
**Confuse:** the same word in two contexts with different meanings, translated at the edge. That is the positive shape.

### 5. OneOwnerOrShared

**Question:** Does one owner hold decision rights?

**Anti:** Two owners, or no owner, are presented as a boundary.
**Positive:** One owner holds decision rights; a missing owner is recorded as a governance finding, not as a different boundary.

**Signature:** shared code ownership; a model changed by two teams; a context with no named owner.
**Source:** outline §2.5 (autonomy).
**Mode:** both.
**PHP surface:** pending.
**Confuse:** an unowned region can still hold one model. It lacks governance, not existence.

### 6. OneOutcomeOrDrift

**Question:** Does the context produce one outcome?

**Anti:** Two outcomes joined by "and" share one language and diverge silently.
**Positive:** One outcome per context; a second outcome is recorded as a drift risk; split only when the rules already differ.

**Signature:** a context with two verbs that serve different business results; a purpose statement with "and"; two change streams that touch the same language.
**Source:** outline §2.5 (purpose).
**Mode:** both.
**PHP surface:** pending.
**Confuse:** two outcomes that are steps of one policy. That is one outcome.

### 7. LogicInView

**Question:** Does the view decide, or does it render a decision made elsewhere?

**Anti:** A template computes totals, discounts, eligibility, or status; the same rule is copied into each view.
**Positive:** The view receives a prepared model; the rule lives in the domain or application layer, and every surface reads the same decision.

**Signature:** arithmetic, conditionals, or policy branches in a template; a view that reads many fields and writes a derived value; the same rule in a web view, an API serializer, and a console command.
**Source:** outline §2.4–§2.5; phase: current-state discovery.
**Mode:** both.
**PHP surface:** first batch.
**Confuse:** a view that formats a value is not deciding a rule. A view model that carries a computed value is the positive shape.

### 8. OneTruthOrCopies

**Question:** Is there one writer and one source per fact?

**Anti:** Competing writers update one fact; copied rules disagree; one column carries several lifecycles.
**Positive:** One writer and one source per fact; each rule derives from one policy; each lifecycle matches its model.

**Signature:** two repositories write the same column; the same match or conditional appears in two contexts; no source of truth for a value.
**Source:** outline §2.5 (identity) and §3.3 (Big Ball of Mud); phase: current-state discovery.
**Mode:** both.
**PHP surface:** first batch.
**Confuse:** a read replica or a published projection is a derived view, not a second writer.

### 9. ContractOrSharedArtifact

**Question:** Is the integration an explicit contract?

**Anti:** Two contexts share a table, schema, or library with no contract owner and no direction.
**Positive:** Each crossing has a contract owner, a direction, and a mechanism; the interface hides its mechanics; the pattern label follows the evidence.

**Signature:** two repositories write one table; a shared utility package changes without a versioned contract; no named owner for the interface; the contract exists but callers must know storage, SQL, or network quirks (leaky abstraction).
**Source:** outline §2.5 and §3.3; phase: current-state discovery.
**Mode:** both.
**PHP surface:** first batch.
**Confuse:** a Shared Kernel is jointly governed and compatibility-tested. A utility library or an ungoverned schema is not a Shared Kernel. A leaky interface is a contract that fails this shape, not a different pattern.

### 10. SparseCutOrTangle

**Question:** Do dependencies point one way?

**Anti:** Cycles, bypasses, hidden runtime order, and shared mutable state make every change a cross-boundary change.
**Positive:** Dependencies point one way; crossings go through a contract or an event; the cut is sparse and changes stay local.

**Signature:** cyclic imports or calls; direct instantiation across a boundary; event order that only runtime reveals; shared mutable state; one change touches many classes (shotgun surgery); repeated change coupling.
**Source:** phase: current-state discovery; outline §3.3.
**Mode:** both.
**PHP surface:** first batch.
**Confuse:** a shared transaction is evidence of write coupling, not a reason to merge contexts. A single class that changes for many unrelated reasons is `GodOrSliced`, not this shape.

### 11. EvidenceOrLabel

**Question:** Does the pattern label follow the evidence?

**Anti:** A pattern name is pasted on an integration with no matching evidence.
**Positive:** The relationship is described factually; confidence is recorded; if no pattern fits, the label stays open.

**Signature:** a Shared Kernel label with no joint tests; a Conformist label with no upstream model; a diagram label that no code supports.
**Source:** phase: current-state discovery; outline §3.3.
**Mode:** as-is + design review.
**PHP surface:** pending.
**Confuse:** a pattern that fits after the evidence is a positive label, not a forced one.

### 12. MudOrSize

**Question:** Is the region mud by boundary failure, or just large?

**Anti:** Size, age, one deployment, or low coverage is called Big Ball of Mud.
**Positive:** Mud means no reliable internal boundary: no term has one meaning, no invariant reads as one policy. Contain the region and carve it.

**Signature:** a large namespace with duplicated rules and mixed terms; a small but boundary-free region; a rewrite proposal justified only by size.
**Source:** outline §3.3.
**Mode:** both.
**PHP surface:** pending.
**Confuse:** a large codebase with working boundaries is not mud. One symptom is a hypothesis, not proof.

### 13. ObservedOrAsserted

**Question:** Is the map claim grounded?

**Anti:** An org chart, a ticket, or one symptom is presented as a boundary.
**Positive:** Each claim is observed or inferred; confidence is recorded; one symptom is a hypothesis; the map is revised after each trace.

**Signature:** a map edge with no code or language evidence; a boundary claim from the org chart alone; a single symptom treated as proof.
**Source:** phase: current-state discovery; outline §2.5.
**Mode:** as-is.
**PHP surface:** pending.
**Confuse:** an inferred edge with high confidence is still inferred. It is not the same as observed.

### 14. SliceOrRewrite

**Question:** Is the change incremental?

**Anti:** A rewrite is started to fix the architecture before an ACL exists; teams move first.
**Positive:** Each gap gets preserve, protect, or change; the ACL comes first; one slice at a time; teams last; the target is a hypothesis.

**Signature:** a big-bang replacement; a new model and a new store with no adapter; team changes before the contexts are visible.
**Source:** phase: transition planning; outline §3.3.
**Mode:** both.
**PHP surface:** first batch.
**Confuse:** a target map is a hypothesis, not a blueprint. Refinement after each slice is part of the positive shape.

## Model and code shapes

### 15. PrimitiveOrValue

**Question:** Does the type carry the meaning, or is it a raw primitive?

**Anti:** A field, parameter, or return value is a raw `int`, `string`, or `bool`; magic values, comments, and validation carry the meaning instead.
**Positive:** The type names the term and holds its invariant; a value object, enum, or refined type is the usual mechanism.

**Signature:** magic strings or integers; booleans that encode a state; a phone number, money amount, or identifier passed as a primitive; validation repeated at call sites; a comment that explains the allowed values; repeated parameter groups that always travel together (data clumps).
**Source:** outline §2.2 and §2.5; phase: current-state discovery; design review.
**Mode:** both.
**PHP surface:** second batch.
**Confuse:** a primitive at an API or storage edge is not the same failure. The anti is a primitive inside the model, where the term should be explicit. A value object that carries two meanings is the `OneMeaningOrFused` anti, not this shape.

### 16. RecordOrModel

**Question:** Is the object a record, or does it carry the rule it represents?

**Anti:** The object holds data and accessors only; the rules live in services, controllers, or views; a method reads another object's data more than its own (feature envy).
**Positive:** The object owns its invariants and the rule that changes them; an application service coordinates, it does not compute the model.

**Signature:** getters and setters only; an `OrderService` that calculates the order total; a method that reaches into another object's fields; rules duplicated across services; a model that cannot reject an invalid state.
**Source:** outline §2.2 and §2.5; phase: current-state discovery; design review.
**Mode:** both.
**PHP surface:** second batch.
**Confuse:** `LogicInView` is one leak path; `RecordOrModel` is the model that has no rule to begin with. A model with one rule and no behavior elsewhere is not anemic.

### 17. GodOrSliced

**Question:** Is one object one responsibility, or all responsibilities?

**Anti:** One class knows or does too much; everything references it; unrelated changes ripple; the class changes for many unrelated reasons (divergent change).
**Positive:** Responsibilities are sliced and composed; each class answers for one reason to change.

**Signature:** a class with many unrelated public methods; a class used by most modules; a change to one feature forces edits in the same class again and again; a class name with "Manager", "Service", or "Helper" that covers unrelated work.
**Source:** phase: current-state discovery; design review.
**Mode:** both.
**PHP surface:** second batch.
**Confuse:** `MudOrSize` is region-scale and explicitly says size is not the property. A God Object is a class-scale status condition; a large class with one responsibility is not this shape. A sliced class that still shares mutable state is `SparseCutOrTangle`, not this shape.
