----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.05.2025 14:45:38
-- Design Name: 
-- Module Name: Add_Sub - Behavioral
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

entity Add_Sub is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           M : in STD_LOGIC;    -- choose add / sub
           S : out STD_LOGIC_VECTOR (3 downto 0);
           F_Reg : out STD_LOGIC_VECTOR (1 downto 0));
           
end Add_Sub;

architecture Behavioral of Add_Sub is

component FA 
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           Cin : in STD_LOGIC;
           S : out STD_LOGIC;
           Cout : out STD_LOGIC);
end component;
signal BM, OutSum : std_logic_vector(3 downto 0);
signal C1,C2,C3,C4, OverFlow : std_logic;


begin
    
    BM(0) <= B(0) XOR M;
    BM(1) <= B(1) XOR M;
    BM(2) <= B(2) XOR M;
    BM(3) <= B(3) XOR M;

    FA_0 : FA
        port map(
            A => A(0),
            B => BM(0),
            Cin => M,
            S => OutSum(0),
            Cout => C1
        );
        
    FA_1 : FA
        port map(
            A => A(1),
            B => BM(1),
            Cin => C1,
            S => OutSum(1),
            Cout => C2
        );
        
    FA_2 : FA
        port map(
            A => A(2),
            B => BM(2),
            Cin => C2,
            S => OutSum(2),
            Cout => C3
        );
        
    FA_3 : FA
        port map(
            A => A(3),
            B => BM(3),
            Cin => C3,
            S => OutSum(3),
            Cout => C4
        );
        
        S <= OutSum ;                          
        OverFlow <= C4 XOR C3;
    
        -- flag regs for store flags 
        F_Reg(0) <= C4;  --carry        ()                                                                 
        F_Reg(1) <= NOT (OutSum(0) OR OutSum(1) OR OutSum(2) OR OutSum(3));  --ZeroFlag
     
end Behavioral;