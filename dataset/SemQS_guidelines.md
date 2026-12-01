# Semantic Quality Score (SemQS) Guidelines

Evaluate each sample against three criteria: **Semantic Completeness**, **Information Consistency**, and **Visual Content Alignment**. Each criterion has three independently scored dimensions.

1. **Scoring scale.** Score each dimension from 0 to 2.
   - **2:** The description meets the requirements of the dimension.
   - **1:** The description contains minor omissions, discrepancies, or imprecision that do not change the main scientific meaning.
   - **0:** The description contains a major omission, a serious error, or a clear conflict with the evaluation evidence.
2. **What each criterion measures.**
   - **Semantic Completeness** asks only whether the **Model Description** covers the key information in the **Ground Truth**.
   - **Information Consistency** asks only whether the key information in the **Model Description** is consistent with the **Ground Truth**.
   - **Visual Content Alignment** asks only whether the **Model Description** is supported by the original phase diagram. The description does not need to cover all the visual information in the diagram.
3. **Scoring procedure.**
   - Score all nine dimensions independently.
   - Use only the **Ground Truth** to assess **Semantic Completeness** and **Information Consistency**.
   - Use only the original phase diagram image to assess **Visual Content Alignment**.
   - Do not require a verbatim match. Different wording, word order, or scientifically equivalent expressions do not warrant a deduction.
   - **Semantic Completeness** checks whether the model covers the key information in the Ground Truth, regardless of whether it gets the facts right. **Information Consistency** checks whether the key information the model does describe agrees with the facts, relationships, and scientific meaning of the Ground Truth.

## Semantic Dimension Definitions

### `materials_system` Materials System

Describe the materials system shown in the phase diagram, such as a binary, ternary, or multicomponent system. Identify the main elements, compounds, or compositional systems involved.

### `diagram_type` Phase Diagram Type

Describe the type of phase diagram, such as an isothermal section, a vertical section, a liquidus projection, a liquidus surface, or a composite diagram.

### `diagram_completeness` Phase Diagram Completeness

Describe whether the phase diagram is complete or partial. Explain whether it covers the entire composition range of the materials system or only a specific composition interval, subsystem, or element-rich region.

### `phase_regions_boundaries` Phase Regions and Boundaries

Describe the visible phase regions and boundaries, including single-phase, two-phase, and three-phase regions and their topological relationships. Identify important boundaries such as the liquidus, solidus, solvus, miscibility-gap boundaries, and visible horizontal invariant lines.

### `invariant_reactions` Invariant Reactions

- **Congruent melting:** A liquid transforms directly into a single solid phase, or a solid melts directly into a liquid of the same composition. There is one phase on each side of the reaction, as in L → A or A → L. The topology shows a continuous solidification or melting relationship between the liquid and solid phase regions, typically bounded by the liquidus and solidus, with an L + A two-phase region between them.
- **Eutectic reaction:** A liquid transforms into two solid phases at a fixed temperature: L → A + B. Typically, two liquidus lines converge at the eutectic point, and an A + B two-phase region lies below the horizontal eutectic isotherm.
- **Eutectoid reaction:** A solid phase decomposes into two distinct solid phases at a fixed temperature: A → B + C. Typically, the high-temperature single-solid-phase region terminates at the eutectoid point, and a B + C two-phase region lies below the horizontal eutectoid isotherm.
- **Monotectic reaction:** A liquid decomposes into another liquid and a solid phase at a fixed temperature: L1 → L2 + A. The fields of L1, L2, and A meet near the monotectic isotherm. This reaction is typically associated with liquid immiscibility.
- **Metatectic reaction:** On heating, a solid phase transforms into a liquid and another solid phase: A → L + B. The single-solid-phase region terminates at the metatectic isotherm and meets the L + B two-phase region.
- **Peritectic reaction:** A liquid and a solid phase react at a fixed temperature to form a new solid phase: L + A → B. Typically, the L + A two-phase region terminates at the peritectic isotherm and meets the single-phase region of the newly formed solid B.
- **Peritectoid reaction:** Two solid phases react at a fixed temperature to form another solid phase: A + B → C. The A + B two-phase region terminates at the peritectoid isotherm and meets the single-phase region of the newly formed solid C.
- **Syntectic reaction:** Two distinct liquids react at a fixed temperature to form a solid phase: L1 + L2 → A. The regions of L1, L2, and solid A meet near the syntectic isotherm, showing that the two liquids react to form a single solid phase.

## Semantic Completeness

`semantic_completeness`

### 1-1 Semantic Dimension Completeness

**Standard:** Determine whether the **Model Description** includes the information in the **Ground Truth** that corresponds to the given **semantic dimension**.

- **0:** An entire major semantic dimension is missing, or key aspects within it are clearly omitted.
- **1:** Only secondary details are missing, and the main meaning is preserved.
- **2:** All major semantic dimensions are fully covered.

**Example of a deduction**

**Ground Truth:** The Mg-Ni-Zn system has been partially investigated. The liquidus surface projection shows a ternary eutectic point (E) at 482°C (approximately 485°C), with a composition of 8.47 at.% Ni, 11.77 at.% Zn, and 79.76 at.% Mg, corresponding to L ↔ (Mg) + Mg₂Ni + τ. Given the relatively well-established MgNi₂-MgZn₂ quasibinary section, the primary crystallization field of τ should shift from T to T'. Because τ forms through a peritectic reaction, the eutectic e₂ between (Mg) and τ at 490°C needs further confirmation. The liquidus surface projection was constructed using three temperature-varying sections established by the researchers. However, too few data points for the isotherms in the primary crystallization field of τ were obtained from those sections. The isotherms are therefore shown as dashed lines and need to be reexamined. A transformation reaction is also shown at 700°C, at a composition of 18.89 at.% Ni, 12.03 at.% Zn, and 69.08 at.% Mg. The liquidus surface projection is limited to the primary crystallization fields of (Mg), (Mg₂Ni), (MgNi₂), and τ. Another ternary eutectic reaction occurs at 751°C at a composition of 16.7 at.% Mg, 33.3 at.% Ni, and 50 at.% Zn, within a portion of the Ni-Zn-MgZn₂-MgNi₂ range that the study did not cover. The reaction is L ↔ τ + β'-NiZn + Ni₅Zn₂₁.

**Model Description:** The Mg-Ni-Zn liquidus surface projection shows a ternary eutectic point E at approximately 482°C, with the reaction L ↔ (Mg) + Mg₂Ni + τ. The projection covers only part of the primary crystallization fields of (Mg), (Mg₂Ni), (MgNi₂), and τ.

**Scoring Rationale:** The model covers only the system, the diagram type, one eutectic reaction, and the scope of the projection. It leaves out several key aspects of the Ground Truth: the proposed correction to the primary crystallization field of τ, the need to confirm e₂, the lack of isotherm data in the τ field, the transformation reaction at 700°C, and the other ternary eutectic reaction at 751°C. The semantic coverage is therefore incomplete.

### 1-2 Basic Information Completeness

**Standard:** Determine whether the **Model Description** includes the basic phase diagram information explicitly stated in the **Ground Truth**. This includes the materials system or chemical composition system, diagram type, coordinate system, composition range or scope, key phase regions or boundaries, and any other basic information explicitly given. Consider only information the Ground Truth states. Deduct points when important basic information is missing.

**Example of a deduction**

**Ground Truth:** The Mg-Ni-Zn system has been partially investigated. The diagram is a liquidus surface projection limited to the primary crystallization fields of (Mg), (Mg₂Ni), (MgNi₂), and τ. There is a ternary eutectic point E at 482°C (approximately 485°C), with a composition of 8.47 at.% Ni, 11.77 at.% Zn, and 79.76 at.% Mg.

**Model Description:** The system has a ternary eutectic reaction at approximately 482°C: L ↔ (Mg) + Mg₂Ni + τ.

**Scoring Rationale:** The model preserves one reaction but omits important basic information: the Mg-Ni-Zn system, the fact that the diagram is a liquidus surface projection, and the fact that the projection is limited to the primary crystallization fields of (Mg), (Mg₂Ni), (MgNi₂), and τ.

### 1-3 Reasoning Information Completeness

**Standard:** Determine whether the **Model Description** includes the expert analyses, explanations, comparisons, hypotheses, judgments, or scientific conclusions explicitly stated in the **Ground Truth**. These include explanations of phase evolution and invariant reactions, thermodynamic analyses, and judgments about what needs further confirmation or investigation.

**Example of a deduction**

**Ground Truth:** Given the relatively well-established MgNi₂-MgZn₂ quasibinary section, the primary crystallization field of τ should shift from T to T'. Because τ forms through a peritectic reaction, the eutectic e₂ between (Mg) and τ at 490°C needs further confirmation. Too few data points for the isotherms in the primary crystallization field of τ were obtained from the temperature-varying sections. The isotherms are therefore shown as dashed lines and need to be reexamined.

**Model Description:** The Mg-Ni-Zn liquidus surface projection shows a ternary eutectic point E at approximately 482°C, a transformation reaction at 700°C, and another ternary eutectic reaction at 751°C.

**Scoring Rationale:** The model preserves several facts about the diagram but omits the main expert analyses and judgments in the Ground Truth: the MgNi₂-MgZn₂ quasibinary section supports shifting the primary crystallization field of τ from T to T'; because τ forms through a peritectic reaction, e₂ at 490°C needs further confirmation; and the dashed isotherms in the primary crystallization field of τ need to be reexamined because the data points are insufficient.

## Information Consistency

### 2-1 Semantic Dimension Consistency

**Standard:** Determine whether the key information in the **Model Description** for the specified **semantic dimension** is consistent with the corresponding information in the **Ground Truth**. Consider the materials system, phase diagram type, phase regions and boundaries, composition-temperature relationships, and phase evolution, among other relevant information. Do not deduct points for different wording, sentence structure, or scientifically equivalent expressions. Deduct points if key states, properties, numerical meanings, or scientific interpretations are misstated or misunderstood.

**Example of a deduction**

**Ground Truth:** The Mg-Ni-Zn liquidus surface projection is limited to the primary crystallization fields of (Mg), (Mg₂Ni), (MgNi₂), and τ. Too few data points for the isotherms in the primary crystallization field of τ were obtained from the temperature-varying sections. The isotherms are therefore shown as dashed lines and need to be reexamined.

**Model Description:** The complete liquidus surface projection of the Mg-Ni-Zn system covers the entire ternary composition range, and all major primary crystallization fields and isotherms have been established.

**Scoring Rationale:** The Ground Truth explicitly states that the projection covers only some primary crystallization fields and that the isotherm data in the τ field are insufficient and require further investigation. The model incorrectly presents partial and uncertain coverage as complete and fully established. This is a major semantic inconsistency.

### 2-2 Terminology Consistency

**Standard:** Determine whether the element names, compound names or chemical formulas, phase names, reaction names, and thermodynamic terminology in the **Model Description** are consistent with the **Ground Truth**. Standard abbreviations, full terms, and equivalent terms with the same scientific meaning are acceptable. Deduct points for incorrect elements, compounds, phase names, or reaction names, or for terms with a different scientific meaning.

**Example of a deduction**

**Ground Truth:** There is a ternary eutectic point E at approximately 482°C, corresponding to L ↔ (Mg) + Mg₂Ni + τ.

**Model Description:** A ternary peritectic reaction occurs at approximately 482°C: L ↔ (Mg) + Mg₂Ni + σ.

**Scoring Rationale:** The Ground Truth explicitly identifies the reaction at 482°C as ternary eutectic and specifies τ as a phase in the reaction. The model incorrectly replaces τ with σ, which is a phase-name error.

### 2-3 Entity Relationship Consistency

**Standard:** Determine whether the relationships between scientific entities in the **Model Description** are consistent with the **Ground Truth**. These include relationships between phases, phase transformation paths, invariant reactions, temperature-composition relationships, and relationships between phase regions. Deduct points for incorrect entity relationships, reversed transformation directions, incorrect phase coexistence relationships, or incorrect associations among temperature, composition, and phases.

**Example of a deduction**

**Ground Truth:** The ternary eutectic reaction at approximately 482°C is L ↔ (Mg) + Mg₂Ni + τ. The other ternary eutectic reaction, at 751°C, is L ↔ τ + β'-NiZn + Ni₅Zn₂₁.

**Model Description:** The ternary eutectic reaction at 751°C is L ↔ (Mg) + Mg₂Ni + τ, while the ternary eutectic reaction at approximately 482°C is L ↔ τ + β'-NiZn + Ni₅Zn₂₁.

**Scoring Rationale:** The model swaps the products of the two ternary eutectic reactions, incorrectly associating each set of products with the other's temperature.

## Visual Content Alignment

### 3-1 Visual Entity Alignment

**Standard:** Use only annotations that can be seen directly in the **Original Phase Diagram** to determine whether the **Model Description** correctly identifies element names, composition labels, compound names or chemical formulas, phase names, legend labels, and in-figure text. Each entity stated by the model should have corresponding visible evidence in the diagram. Deduct points for misreading labels, confusing distinct entities, or reporting entities not present in the diagram.

The **Model Description** does not need to cover everything visible in the diagram.

**Example of a deduction**

**Original Phase Diagram:** The example diagram visibly labels the phases (Mg), Mg₂Ni, MgNi₂, τ, β'-NiZn, and Ni₅Zn₂₁, as well as the system elements Mg, Ni, and Zn.

**Model Description:** The diagram labels phases including (Mg), Mg₂Ni, MgNi₂, σ, β'-NiZn, and Ni₃Zn₂₁.

**Scoring Rationale:** The model misreads the visible labels τ and Ni₅Zn₂₁ as σ and Ni₃Zn₂₁, respectively. Both are visual entity identification errors.

### 3-2 Spatial Relationship Alignment

**Standard:** Use only the spatial structure actually shown in the **Original Phase Diagram** to determine whether the **Model Description** correctly describes the relative positions of phase regions, the locations of phase boundaries, adjacency relationships, and the distribution of regions along composition or temperature axes. Deduct points for incorrect region positions, reversed spatial relationships, incorrect descriptions of adjacency or separation, or incorrect interpretations of phase boundary structure.

**Example of a deduction**

**Original Phase Diagram:** In the example diagram, e₂ is labeled between the regions associated with (Mg) and τ. The primary crystallization field of τ lies on the T' side, and some isotherms in that field are dashed.

**Model Description:** e₂ lies between the Mg₂Ni and τ regions. The primary crystallization field of τ lies on the T side, and all isotherms in that field are solid.

**Scoring Rationale:** The stated neighbors of e₂, the position of the primary crystallization field of τ, and the description of the dashed isotherms in that field all conflict with the example diagram.

### 3-3 Numerical Relationship Alignment

**Standard:** Use only numerical values and coordinate information directly visible in the **Original Phase Diagram** to determine whether the **Model Description** correctly states coordinate ranges, axis units, axis labels, tick values, temperature-composition relationships, and numerical conditions associated with phase regions or transformations. Deduct points for incorrect coordinate ranges, axis units, tick values, temperatures, or composition relationships, and for numerical values absent from or unsupported by the diagram.

**Example of a deduction**

**Original Phase Diagram:** In the example diagram, the ternary eutectic point E is labeled at approximately 482-485°C, corresponding to approximately 8.47 at.% Ni, 11.77 at.% Zn, and 79.76 at.% Mg. The other ternary eutectic point is labeled at 751°C, corresponding to 16.7 at.% Mg, 33.3 at.% Ni, and 50 at.% Zn.

**Model Description:** The ternary eutectic point E is at 582°C, with a composition of 18.47 at.% Ni, 11.77 at.% Zn, and 69.76 at.% Mg. The eutectic point at 751°C has a composition of 33.3 at.% Mg, 16.7 at.% Ni, and 50 at.% Zn.

**Scoring Rationale:** The model gives the wrong temperature and composition for eutectic point E and swaps the Mg and Ni fractions at the 751°C eutectic point. Both errors conflict with the visible temperature-composition relationships in the example diagram.
