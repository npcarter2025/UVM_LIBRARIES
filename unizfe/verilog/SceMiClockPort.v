(* zebu_model *)
module SceMiClockPort (
  Cclock,
  Creset
);

  parameter ClockNum = 1;
  parameter RatioNumerator = 1, RatioDenominator = 1;
  parameter DutHi=0, DutLo = 100, Phase = 0;
  parameter ResetCycles = 8;

  output Cclock;
  output Creset;

endmodule
