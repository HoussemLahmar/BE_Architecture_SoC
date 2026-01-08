library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library RISCV;
use RISCV.pack_RISCV32I_types.all;

entity ALU is
    port(
        op    : in  toperation;
        a     : in  std_logic_vector(31 downto 0);
        b     : in  std_logic_vector(31 downto 0);
        c     : out std_logic_vector(31 downto 0)
    );
end entity;

architecture a of ALU is
begin

    process(op, a, b)
        variable c_tmp : std_logic_vector(31 downto 0);
        variable shamt : integer range 0 to 31; -- shift amount
    begin
        -- extract shift amount from lower 5 bits of b
        shamt := to_integer(unsigned(b(4 downto 0)));

        case op is
            when OP_ADD   => c_tmp := std_logic_vector(signed(a) + signed(b));

            when OP_SUB   => c_tmp := std_logic_vector(signed(a) - signed(b));

            when OP_AND   => c_tmp := a and b;
            
            when OP_OR    => c_tmp := a or b;
            
            when OP_XOR   => c_tmp := a xor b;
            
            when OP_EQ    =>
                if a = b then
                    c_tmp := (31 downto 1 => '0') & '1';
                else
                    c_tmp := (others => '0');
                end if;
            
            when OP_NEQ   =>
                if a /= b then
                    c_tmp := (31 downto 1 => '0') & '1';
                else
                    c_tmp := (others => '0');
                end if;
            
            when OP_LT    =>
                if signed(a) < signed(b) then
                    c_tmp := (31 downto 1 => '0') & '1';
                else
                    c_tmp := (others => '0');
                end if;
            
            when OP_LTU   =>
                if unsigned(a) < unsigned(b) then
                    c_tmp := (31 downto 1 => '0') & '1';
                else
                    c_tmp := (others => '0');
                end if;
            
            when OP_GE    =>
                if signed(a) >= signed(b) then
                    c_tmp := (31 downto 1 => '0') & '1';
                else
                    c_tmp := (others => '0');
                end if;
            
            when OP_GEU   =>
                if unsigned(a) >= unsigned(b) then
                    c_tmp := (31 downto 1 => '0') & '1';
                else
                    c_tmp := (others => '0');
                end if;

            -- FIXED SHIFT OPERATIONS
            when OP_SLL   => c_tmp := std_logic_vector(shift_left(unsigned(a), shamt));
            when OP_SRL   => c_tmp := std_logic_vector(shift_right(unsigned(a), shamt));
            when OP_SRA   => c_tmp := std_logic_vector(shift_right(signed(a), shamt));

            when OP_PASSA => c_tmp := a;
            when OP_PASSB => c_tmp := b;

            when others   => c_tmp := (others => '0');
        end case;

        c <= c_tmp;
    end process;

end a;
