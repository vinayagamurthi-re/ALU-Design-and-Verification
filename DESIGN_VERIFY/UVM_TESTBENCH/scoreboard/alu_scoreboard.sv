class alu_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(alu_scoreboard)

    uvm_analysis_imp #(alu_sequence_item, alu_scoreboard) analysis_export;

    int pass_count = 0;
    int fail_count = 0;

    function new(string name = "alu_scoreboard",
                 uvm_component parent = null);
        super.new(name, parent);
        analysis_export = new("analysis_export", this);
    endfunction

    // Receive transactions from the monitor
    function void write(alu_sequence_item item);

        bit [7:0] expected_result;
        bit expected_carry;
        bit expected_negative;
        bit expected_zero;
        bit expected_overflow;

        bit [8:0] temp;
        bit [2:0] shift_amount;

        // Default expected values
        expected_result   = 8'b0;
        expected_carry    = 1'b0;
        expected_negative = 1'b0;
        expected_zero     = 1'b0;
        expected_overflow = 1'b0;

        shift_amount = item.B[2:0];

        // Independent reference calculation
        case (item.opcode)

            // ADD
            3'b000: begin
                temp = {1'b0, item.A} + {1'b0, item.B};

                expected_result = temp[7:0];
                expected_carry  = temp[8];

                expected_overflow =
                    ~(item.A[7] ^ item.B[7]) &
                     (item.A[7] ^ expected_result[7]);
            end

            // SUB
            3'b001: begin
                expected_result = item.A - item.B;
                expected_carry  = (item.A >= item.B);

                expected_overflow =
                    (item.A[7] ^ item.B[7]) &
                    (item.A[7] ^ expected_result[7]);
            end

            // AND
            3'b010: begin
                expected_result = item.A & item.B;
            end

            // OR
            3'b011: begin
                expected_result = item.A | item.B;
            end

            // XOR
            3'b100: begin
                expected_result = item.A ^ item.B;
            end

            // NOT A
            3'b101: begin
                expected_result = ~item.A;
            end

            // Shift Left Logical
            3'b110: begin
                expected_result = item.A << shift_amount;

                if (shift_amount != 0)
                    expected_carry = item.A[8 - shift_amount];
            end

            // Shift Right Logical
            3'b111: begin
                expected_result = item.A >> shift_amount;

                if (shift_amount != 0)
                    expected_carry = item.A[shift_amount - 1'b1];
            end

        endcase

        // Common status flags
        expected_negative = expected_result[7];
        expected_zero     = (expected_result == 8'b0);

        // Compare expected and actual outputs
        if ((item.result   !== expected_result)   ||
            (item.carry    !== expected_carry)    ||
            (item.negative !== expected_negative) ||
            (item.zero     !== expected_zero)     ||
            (item.overflow !== expected_overflow)) begin

            fail_count++;

            `uvm_error("ALU_MISMATCH",
                $sformatf(
                    "A=%0d B=%0d opcode=%03b | Expected: result=%0d carry=%b negative=%b zero=%b overflow=%b | Actual: result=%0d carry=%b negative=%b zero=%b overflow=%b",
                    item.A, item.B, item.opcode,
                    expected_result, expected_carry,
                    expected_negative, expected_zero,
                    expected_overflow,
                    item.result, item.carry,
                    item.negative, item.zero,
                    item.overflow))

        end
        else begin

            pass_count++;

            `uvm_info("ALU_PASS",
                $sformatf(
                    "A=%0d B=%0d opcode=%03b result=%0d",
                    item.A, item.B, item.opcode, item.result),
                UVM_MEDIUM)

        end

    endfunction

    // Print final scoreboard summary
    function void report_phase(uvm_phase phase);
        super.report_phase(phase);

        `uvm_info("ALU_SCOREBOARD",
            $sformatf(
                "SUMMARY: PASS=%0d FAIL=%0d TOTAL=%0d",
                pass_count, fail_count, pass_count + fail_count),
            UVM_NONE)

    endfunction

endclass
