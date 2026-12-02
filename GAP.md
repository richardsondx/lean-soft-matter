# GAP, lean-soft-matter

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Random close packing: a definition and a predicted value of the random close packing fraction of hard spheres. Source: open. Status: stated in Lean as a recorded schema form, JammingStatement, with `JammingPoint` as a parameter, not proved. Commons id: PC-000531.
- G2: The Gardner transition: whether a Gardner phase intervenes between the hard sphere glass and jamming. Source: Gardner, Spin glasses with p-spin interactions, Nuclear Physics B 257 (1985), for the model class. Status: not built here. No glass free energy landscape is defined in this file. Commons id: PC-000532.
- G3: The ideal glass transition: whether ultrastable glasses establish an equilibrium ideal glass transition. Source: open. Status: stated in Lean as a recorded schema form, GlassTransitionStatement, with `GlassTransition` as a parameter, not proved. Commons id: PC-000550.
- G4: Entangled polymer relaxation: backbone relaxation and shear banding in entangled melts, the reptation layer. Source: Doi and Edwards, The Theory of Polymer Dynamics (1986), for the model class. Status: stated in Lean as a recorded schema form, PolymerDynamicsStatement, with `EntangledRelaxation` as a parameter, not proved. Commons ids: PC-000541, PC-000564.
- G5: Granular rheology near arrest: a transferable nonlocal rheology for dense granular flow. Source: open. Status: not built here. No flow rule or stress field is defined in this file. Commons id: PC-000536.
- G6: Yielding of amorphous solids: the critical endpoint between ductile and brittle yielding. Source: open. Status: not built here. Commons id: PC-000533.
- G7: The link from the recorded algebra of this file to the collective layer: from packing fractions, contact counts, and chain sizes as real numbers, to packings, glasses, and melts as physical systems with dynamics. Source: open in Lean. The recorded class is proved in this file. The collective layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: packing fraction positivity and doubling, isostatic count positivity and the zero excess at the isostatic point, ideal chain size positivity and doubling, the shear modulus zero, positivity, and growth laws near jamming, and diffusion positivity and doubling.
- It states the jamming class, the glass transition class, and the entangled polymer class as recorded schema forms. It does not prove them.
- It does not define random close packing, and it does not predict any packing fraction value.
- It does not rebuild any Physlib field. Physlib holds no soft matter file.
