----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.05.2025 02:10:55
-- Design Name: 
-- Module Name: Instruction_Decoder - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Instruction_Decoder is
    Port ( Instruction_Bus : in STD_LOGIC_VECTOR (11 downto 0);
           Reg_Check_For_Jump : in STD_LOGIC_VECTOR (3 downto 0);
           Add_Sub_Sel : out STD_LOGIC;
           Reg_Sel1 : out STD_LOGIC_VECTOR (2 downto 0);
           Reg_Sel2 : out STD_LOGIC_VECTOR (2 downto 0);
           Load_Sel : out STD_LOGIC;
           Reg_EN : out STD_LOGIC_VECTOR (2 downto 0);
           Immeadiate_Val : out STD_LOGIC_VECTOR (3 downto 0);
           Address_to_Jump : out STD_LOGIC_VECTOR (2 downto 0);
           Jump_Flag : out STD_LOGIC);
end Instruction_Decoder;

architecture Behavioral of Instruction_Decoder is

signal Ins : std_logic_vector (1 downto 0);

begin
    Ins <= Instruction_Bus(11 downto 10);
    
    process (Ins, Instruction_Bus, Reg_Check_For_Jump) begin    -- process begin when these are change
        
        Add_Sub_Sel <= '0';
        Jump_Flag <= '0';
        Load_Sel <= '0';
        Reg_Sel1 <= "000"; 
        Reg_Sel2 <= "000";
        Immeadiate_Val <= "0000";
        Reg_EN <= "000";
        Address_to_Jump <= "000";
 
                     
        if Ins = "00" then 
            Reg_Sel1 <= Instruction_Bus(9 downto 7);
            Reg_Sel2 <= Instruction_Bus(6 downto 4);           
            Reg_EN <= Instruction_Bus(9 downto 7);
           
        elsif Ins = "01" then 

            Reg_EN <= Instruction_Bus(9 downto 7);
            Reg_Sel2 <= Instruction_Bus(9 downto 7);
            Add_Sub_Sel <= '1';
                                            
        elsif Ins = "10" then 
                        
            Immeadiate_Val <= Instruction_Bus(3 downto 0);
            Reg_EN <= Instruction_Bus(9 downto 7);
            Load_Sel <= '1'; 
               
        elsif Ins = "11" then
            Address_to_Jump <= Instruction_Bus(2 downto 0);
            Reg_Sel1 <= Instruction_Bus(9 downto 7); 
            if Reg_Check_For_Jump = "0000" then 
                Jump_Flag <= '1';             
            end if;                             
        end if;
    end process;

end Behavioral;
