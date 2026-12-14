---- MODULE ReturnTrip ----
VARIABLE x
Init == x = 0
Start == x = 0 /\ x' = 1
Leave == x = 1 /\ x' = 2
Return == x = 2 /\ x' = 1
Next == Start \/ Leave \/ Return
Spec == Init /\ [][Next]_x /\ WF_x(Start) /\ WF_x(Leave) /\ WF_x(Return)
Home == []<>(x = 0)
====
