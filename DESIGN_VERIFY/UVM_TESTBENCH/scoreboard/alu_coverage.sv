class alu_coverage extends uvm_subscriber #(alu_sequence_item);

    `uvm_component_utils(alu_coverage)

    // Sampled transaction values
    bit [2:0] sampled_opcode;
    bit       sampled_carry;
    bit       sampled_negative;
    bit       sampled_zero;
    bit       sampled_overflow;
    bit [2:0] sampled_shift_amount;

    // Manual functional coverage hit counters
    integer opcode_hits[8];
    integer carry_hits[2];
    integer negative_hits[2];
    integer zero_hits[2];
    integer overflow_hits[2];
    integer shift_hits[4];
    integer cross_hits[8][2];

    // Functional coverage model
    covergroup alu_cg;

        option.per_instance = 1;

        // Coverage for all eight ALU operations
        opcode_cp: coverpoint sampled_opcode {
            bins ADD    = {3'b000};
            bins SUB    = {3'b001};
            bins AND_OP = {3'b010};
            bins OR_OP  = {3'b011};
            bins XOR_OP = {3'b100};
            bins NOT_OP = {3'b101};
            bins SLL    = {3'b110};
            bins SRL    = {3'b111};
        }

        // Status flag coverage
        carry_cp: coverpoint sampled_carry;
        negative_cp: coverpoint sampled_negative;
        zero_cp: coverpoint sampled_zero;
        overflow_cp: coverpoint sampled_overflow;

        // Shift amount coverage
        shift_amount_cp: coverpoint sampled_shift_amount
            iff (sampled_opcode inside {3'b110, 3'b111}) {

            bins shift_zero   = {0};
            bins shift_one    = {1};
            bins shift_middle = {[2:6]};
            bins shift_max    = {7};
        }

        // Opcode and zero flag cross coverage
        opcode_zero_cross: cross opcode_cp, zero_cp {

            ignore_bins not_zero_result =
                binsof(opcode_cp) intersect {3'b101} &&
                binsof(zero_cp) intersect {1'b1};

        }

    endgroup

    // Constructor
    function new(string name = "alu_coverage",
                 uvm_component parent = null);

        super.new(name, parent);

        alu_cg = new();

        // Initialize opcode and cross counters
        for (int i = 0; i < 8; i++) begin
            opcode_hits[i] = 0;
            cross_hits[i][0] = 0;
            cross_hits[i][1] = 0;
        end

        // Initialize status flag counters
        for (int i = 0; i < 2; i++) begin
            carry_hits[i] = 0;
            negative_hits[i] = 0;
            zero_hits[i] = 0;
            overflow_hits[i] = 0;
        end

        // Initialize shift counters
        for (int i = 0; i < 4; i++) begin
            shift_hits[i] = 0;
        end

    endfunction

    // Receive monitored transactions
    virtual function void write(alu_sequence_item item);

        // Store sampled values
        sampled_opcode       = item.opcode;
        sampled_carry        = item.carry;
        sampled_negative     = item.negative;
        sampled_zero         = item.zero;
        sampled_overflow     = item.overflow;
        sampled_shift_amount = item.B[2:0];

        // Update opcode counters
        opcode_hits[item.opcode]++;

        // Update status flag counters
        carry_hits[item.carry]++;
        negative_hits[item.negative]++;
        zero_hits[item.zero]++;
        overflow_hits[item.overflow]++;

        // Update opcode-zero cross counters
        // NOT operation cannot produce a zero result
        if (!(item.opcode == 3'b101 && item.zero == 1'b1)) begin
            cross_hits[item.opcode][item.zero]++;
        end

        // Update shift amount category counters
        if (item.opcode == 3'b110 || item.opcode == 3'b111) begin

            case (item.B[2:0])

                0: shift_hits[0]++;
                1: shift_hits[1]++;
                2, 3, 4, 5, 6: shift_hits[2]++;
                7: shift_hits[3]++;

            endcase

        end

        // Sample the SystemVerilog covergroup
        alu_cg.sample();

        `uvm_info("ALU_COVERAGE",
            $sformatf(
                "Sampled opcode=%03b carry=%0b negative=%0b zero=%0b overflow=%0b",
                sampled_opcode,
                sampled_carry,
                sampled_negative,
                sampled_zero,
                sampled_overflow),
            UVM_MEDIUM)

    endfunction

    // Detailed functional coverage report
    function void report_phase(uvm_phase phase);

        integer i;
        integer j;

        super.report_phase(phase);

        `uvm_info("ALU_COVERAGE",
            "========== OPCODE COVERAGE HITS ==========",
            UVM_LOW)

        for (i = 0; i < 8; i++) begin

            `uvm_info("ALU_COVERAGE",
                $sformatf("Opcode %03b : Hits = %0d",
                          i, opcode_hits[i]),
                UVM_LOW)

        end

        `uvm_info("ALU_COVERAGE",
            "========== STATUS FLAG COVERAGE HITS ==========",
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            $sformatf("Carry    : 0 = %0d, 1 = %0d",
                      carry_hits[0], carry_hits[1]),
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            $sformatf("Negative : 0 = %0d, 1 = %0d",
                      negative_hits[0], negative_hits[1]),
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            $sformatf("Zero     : 0 = %0d, 1 = %0d",
                      zero_hits[0], zero_hits[1]),
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            $sformatf("Overflow : 0 = %0d, 1 = %0d",
                      overflow_hits[0], overflow_hits[1]),
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            "========== SHIFT AMOUNT COVERAGE HITS ==========",
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            $sformatf("Shift 0   : Hits = %0d", shift_hits[0]),
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            $sformatf("Shift 1   : Hits = %0d", shift_hits[1]),
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            $sformatf("Shift 2-6 : Hits = %0d", shift_hits[2]),
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            $sformatf("Shift 7   : Hits = %0d", shift_hits[3]),
            UVM_LOW)

        `uvm_info("ALU_COVERAGE",
            "========== OPCODE-ZERO CROSS HITS ==========",
            UVM_LOW)

        for (i = 0; i < 8; i++) begin

            for (j = 0; j < 2; j++) begin

                if (!(i == 5 && j == 1)) begin

                    `uvm_info("ALU_COVERAGE",
                        $sformatf(
                            "Opcode %03b, Zero = %0d : Hits = %0d",
                            i, j, cross_hits[i][j]),
                        UVM_LOW)

                end

            end

        end

        `uvm_info("ALU_COVERAGE",
            $sformatf("Overall functional coverage = %0.2f%%",
                      alu_cg.get_coverage()),
            UVM_LOW)

    endfunction

endclass
