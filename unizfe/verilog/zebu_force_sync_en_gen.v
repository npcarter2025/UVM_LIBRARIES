(* zebu_model *)
module zebu_force_sync_en_gen(
    force_cond,
    release_cond,
    final_en);

    input force_cond, release_cond;
    output final_en;

    assign final_en = force_cond? 1: (release_cond? 0: final_en);
endmodule
