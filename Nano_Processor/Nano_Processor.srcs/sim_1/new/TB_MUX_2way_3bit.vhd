----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.05.2025 11:10:50
-- Design Name: 
-- Module Name: TB_MUX_2way_3bit - Behavioral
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

entity TB_MUX_2way_3bit is
--  Port ( );
end TB_MUX_2way_3bit;

architecture Behavioral of TB_MUX_2way_3bit is
component MUX_2way_3bit is
    Port ( A : in STD_LOGIC_VECTOR (2 downto 0);
           B : in STD_LOGIC_VECTOR (2 downto 0);
           Y : out STD_LOGIC_VECTOR (2 downto 0);
           Sel : in STD_LOGIC);
end component;
signal A,B,Y : std_logic_vector (2 downto 0);
signal Sel : std_logic;

begin
UUT : MUX_2way_3bit PORT MAP(
    A => A,
    B => B,
    Y=>Y,
    Sel=>Sel);
    
process
    begin
    A <= "100";
    B<="010";
    Sel<='1';
    wait for 100ns;
    
    Sel <= '0';
    
    wait for 100ns;
    
    B <="011";
    wait for 100ns;
    
    Sel <= '1';
    A <= "101";
    wait for 100ns;
    
    Sel<='0';
wait;
end process;
end Behavioral;