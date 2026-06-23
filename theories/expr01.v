From mathcomp Require Import ssreflect eqtype seq ssrbool.
From iris.program_logic Require Import language.
From iris.proofmode Require Import base tactics classes.
From iris.base_logic Require Export gen_heap ghost_map proph_map.
From iris.base_logic.lib Require Export fancy_updates.
From iris.bi Require Export weakestpre.
From Wasm.iris.rules Require Export iris_example_helper.
From Wasm Require Export operations.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.


Section Main.
  Close Scope byte_scope.


Context `{!wasmG Σ}.

Definition expr01: iris.expr :=
  [AI_basic (BI_const (xx 5));
  AI_basic (BI_const (xx 3));
  AI_basic (BI_binop T_i32 (Binop_i BOI_add));
  AI_basic (BI_const (xx 10));
  AI_basic (BI_binop T_i32 (Binop_i BOI_add))].

Lemma expr01_spec (s : stuckness) (E : coPset) (Φ: val -> iProp Σ) f0:
  ↪[frame] f0 -∗ Φ (immV [xx 18]) -∗ WP expr01 @ s; E {{ v, Φ v ∗ ↪[frame] f0 }}.
Proof.
  (* Could AI fill here? *)
Admitted.

End Main.
