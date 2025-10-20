
+!disks_3
    : true
    <- makeArtifact("Towers", "env.Hanoi", [3], ArtId);
    focus(ArtId);
    .print("Artifact Towers created with 3 disks. ");
    .wait(1000).

+!disks_4
    : true
    <- makeArtifact("Towers", "env.Hanoi", [4], ArtId);
    focus(ArtId);
    .print("Artifact Towers created with 4 disks. ");
    .wait(1000).

+!solveHanoi
    <- isFinished.

+finished(B)
    : B == true
    <- .print("Hanoi finished").

+finished(B)
    : B == false
    <- .print("Hanoi not finished").

+finished(B)
    : B & not(B = true) & not(B = false)
    <- .print("Hanoi boolean error ", B).

// LIMITAÇÃO DE 5 MOVIMENTOS DE CADA TIPO

+!moveAB_1 <- move("A","B").
+!moveAB_2 <- move("A","B").
+!moveAB_3 <- move("A","B").
+!moveAB_4 <- move("A","B").
+!moveAB_5 <- move("A","B").

+!moveAC_1 <- move("A", "C").
+!moveAC_2 <- move("A", "C").
+!moveAC_3 <- move("A", "C").
+!moveAC_4 <- move("A", "C").
+!moveAC_5 <- move("A", "C").

+!moveBA_1 <- move("B", "A").
+!moveBA_2 <- move("B", "A").
+!moveBA_3 <- move("B", "A").
+!moveBA_4 <- move("B", "A").
+!moveBA_5 <- move("B", "A").

+!moveBC_1 <- move("B", "C").
+!moveBC_2 <- move("B", "C").
+!moveBC_3 <- move("B", "C").
+!moveBC_4 <- move("B", "C").
+!moveBC_5 <- move("B", "C").

+!moveCA_1 <- move("C", "A").
+!moveCA_2 <- move("C", "A").
+!moveCA_3 <- move("C", "A").
+!moveCA_4 <- move("C", "A").
+!moveCA_5 <- move("C", "A").

+!moveCB_1 <- move("C", "B").
+!moveCB_2 <- move("C", "B").
+!moveCB_3 <- move("C", "B").
+!moveCB_4 <- move("C", "B").
+!moveCB_5 <- move("C", "B").


{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }
{ include("$moise/asl/org-obedient.asl") }