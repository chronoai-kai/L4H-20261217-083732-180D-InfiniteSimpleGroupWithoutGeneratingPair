# Seven generators for the Ji–Xie–Yang amalgam

The group $\Gamma=S*_H L$ in Ji, Xie, and Yang’s Theorem 1.1
has a generating set of size at most seven. The argument uses
the actions on trees in their proof and gives no lower bound
that decides the existence of a generating pair.

The five common generators may be taken as
$b_2 b_1^{-1}, b_3 b_1^{-1}, b_1^2, b_1b_2, b_1b_3$.
They generate the even-length subgroup of the free group on
$b_1,b_2,b_3$ by Schreier rewriting with representatives $1,b_1$.

The action of $S$ on the even vertices of $T_a$ is primitive,
as shown on page 10. The group $H$ is the stabilizer of the
basepoint in this action, hence maximal proper in $S$.
The element $a_1^2$ belongs to $S$ and moves the basepoint
a distance two along the $a_1$ direction in $T_a$. Thus it
generates $S$ together with $H$.

On the arithmetic side, set $\ell=\ell_{13}\ell_{17}$ using
the two quaternions from page 10. On the 13-tree, $\ell_{17}$
fixes the basepoint and $\ell_{13}$ displaces it by two.
On the 17-tree, $\ell_{13}$ fixes the basepoint, so multiplying
$\ell_{17}$ by $\ell_{13}$ preserves that displacement of two.
Thus $\ell$ moves both coordinates of the base pair.

Let $W=\langle H,\ell\rangle$. The map $L/H\to L/W$ gives an
$L$-invariant equivalence relation on the product of even
vertex sets. The base pair and its image under $\ell$ are
equivalent. By Lemma 3.3 and the spherical transitivity of
the compact stabilizers, the entire product of the two
radius-two spheres belongs to their equivalence class.
Inside that product, each coordinate can be varied by
distance two while keeping the other fixed. The transitivity
of $L$ and the two spherical actions let us translate these
pairs to every pair with the corresponding distances. Any
two even vertices in a tree can be connected by steps of
length two. Hence the equivalence relation is universal,
and $W=L$.

The five common generators, $a_1^2$, and $\ell$ now generate
both vertex groups and therefore $\Gamma$. Lean verifies
this final subgroup argument in CommonGenerators.lean. The
application to the specified vertices and quaternions is the
written proof above. The axiom audit lists propext,
Classical.choice, and Quot.sound.

To replay the two displacement checks, run python3 replay.py.
The quaternion product is $(21,-40,120,-180)$ and has norm
$13^2 17^2$. At each prime the splitting matrix has a unit entry
and determinant of valuation two, giving Smith valuations
$(0,2)$ and tree distance two.

This formalization and replay were developed in Codex using
GPT-6 and are shared under CC BY 4.0.

[Ji, Xie, and Yang, §§3.1–3.3](https://arxiv.org/pdf/2612.22552v1#page=6) · [Earlier rank investigation](https://github.com/lean4human/L4H-20261217-083732-180D-InfiniteSimpleGroupWithoutGeneratingPair/issues/3)
