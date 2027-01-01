// XOR trees whose leaves repeat, for the '-opt delay' XOR-tree balancing
// (issue #81).  A leaf reached an even number of times cancels; one reached
// an odd number of times stays.
module top (
    input  [7:0]  a,
    input  [15:0] x,
    input  [15:0] y,
    output        twice,
    output        thrice,
    output        all_cancel,
    output        gt
);
   // a0 cancels: a1 ^ a2 ^ a3 ^ a4
   assign twice = (a[0] ^ a[1] ^ a[2] ^ a[3]) ^ (a[0] ^ a[4]);

   // a0 is reached three times and stays
   assign thrice = (a[0] ^ a[1] ^ a[2]) ^ (a[0] ^ a[3] ^ a[4]) ^ (a[0] ^ a[5]);

   // every leaf cancels: constant 0
   assign all_cancel = ((a[4] ^ a[5]) ^ (a[6] ^ a[7])) ^
                       ((a[4] ^ a[6]) ^ (a[5] ^ a[7]));

   // a signed comparison also builds a tree with repeated leaves
   assign gt = $signed(x) > $signed(y);
endmodule
