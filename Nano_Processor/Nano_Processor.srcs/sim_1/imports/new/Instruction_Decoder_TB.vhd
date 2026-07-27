----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.05.2025 10:51:34
-- Design Name: 
-- Module Name: Instruction_Decoder_TB - Behavioral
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

entity TB_Instruction_Decoder is
--  Port ( );
end TB_Instruction_Decoder;

architecture Behavioral of TB_Instruction_Decoder is
component Instruction_Decoder is
     Port ( Instruction_Bus : in STD_LOGIC_VECTOR (11 downto 0);
          Reg_Check_For_Jump : in STD_LOGIC_VECTOR (3 downto 0);
          Add_Sub_Sel : out STD_LOGIC;
          Reg_Sel1 : out STD_LOGIC_VECTOR (2 downto 0);
          Reg_Sel2 : out STD_LOGIC_VECTOR (2 downto 0);
          Immeadiate_Val : out STD_LOGIC_VECTOR (3 downto 0);
          Load_Sel : out STD_LOGIC;
          Reg_EN : out STD_LOGIC_VECTOR (2 downto 0);
          Jump_Flag : out STD_LOGIC;
          Address_to_Jump : out STD_LOGIC_VECTOR (2 downto 0));
end component;

signal Instruction_Bus :  STD_LOGIC_VECTOR (11 downto 0);
signal Reg_Check_For_Jump, Immeadiate_Val : std_logic_vector (3 downto 0);
signal Add_Sub_Sel,Jump_Flag,Load_Sel :  STD_LOGIC;
signal Reg_Sel1,Reg_Sel2,Reg_EN,Address_to_Jump :  STD_LOGIC_VECTOR (2 downto 0);

begin
UUT :Instruction_Decoder  PORT MAP (
    Instruction_Bus =>Instruction_Bus,
    Reg_Check_For_Jump => Reg_Check_For_Jump,
    Immeadiate_Val => Immeadiate_Val,
    Add_Sub_Sel => Add_Sub_Sel,
    Jump_Flag => Jump_Flag,
    Load_Sel => Load_Sel,
    Reg_Sel1 =>  Reg_Sel1,
    Reg_Sel2 => Reg_Sel2,
    Reg_EN => Reg_EN,
    Address_to_Jump => Address_to_Jump);
    
process
         begin
     
         Instruction_Bus <= "101110000011";  
         wait for 100 ns;
     
         Instruction_Bus <= "100100000011";  
         wait for 100 ns;
     
         Instruction_Bus <= "100010000001";  
         wait for 100 ns;
     
         Instruction_Bus <= "010010000000";  
         wait for 100 ns;
     
         Instruction_Bus <= "000100010010";  
         wait for 100 ns;
     
         Instruction_Bus <= "001110100111";  
         wait for 100 ns;
     
         Instruction_Bus <= "110100000100";  
         Reg_Check_For_Jump <= "0010";
         wait for 100 ns;
    
         Reg_Check_For_Jump <= "0010";
         wait for 100 ns;             
     
         Instruction_Bus <= "000000000000";  
         wait;
end process ;
end Behavioral;
