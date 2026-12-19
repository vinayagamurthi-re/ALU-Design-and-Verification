module randomization_check;

    alu_transaction txn;

    initial begin

        txn = new();

        $display("RANDOMIZATION CHECK");

        repeat (10) begin

            if (txn.randomize() == 0) begin
                $error("Randomization failed");
                $finish;
            end

            txn.display();

        end

        $display("RANDOMIZATION CHECK COMPLETED");

        $finish;

    end

endmodule
