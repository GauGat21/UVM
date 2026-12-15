
class dff_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(dff_scoreboard)

    // Analysis implementation: receives monitor transactions
    uvm_analysis_imp #(dff_seq_item, dff_scoreboard) analysis_export;

    // Reference model state
    logic expected_q;

    // Counters
    int pass_count;
    int fail_count;


    // Constructor
    function new(string name = "dff_scoreboard",
                 uvm_component parent = null);
        super.new(name, parent);

        analysis_export = new("analysis_export", this);

        expected_q = 1'b0;
        pass_count = 0;
        fail_count = 0;
    endfunction


    // Called whenever monitor publishes a transaction
    function void write(dff_seq_item tr);

        // Calculate expected output
        if (!tr.rst_n)
            expected_q = 1'b0;
        else
            expected_q = tr.d;

        // Compare expected and actual output
        if (expected_q !== tr.q) begin

            fail_count++;

            `uvm_error("DFF_SB",
                $sformatf("MISMATCH: rst_n=%0b d=%0b expected_q=%0b actual_q=%0b",
                          tr.rst_n, tr.d, expected_q, tr.q))

        end
        else begin

            pass_count++;

            `uvm_info("DFF_SB",
                $sformatf("MATCH: expected_q=%0b actual_q=%0b",
                          expected_q, tr.q),
                UVM_MEDIUM)

        end

    endfunction


    // Print final scoreboard summary
    function void report_phase(uvm_phase phase);

        super.report_phase(phase);

        `uvm_info("DFF_SB",
            $sformatf("Scoreboard Summary: PASS=%0d FAIL=%0d",
                      pass_count, fail_count),
            UVM_NONE)

    endfunction

endclass
