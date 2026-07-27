----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.05.2025 11:28:54
-- Design Name: 
-- Module Name: TB_MUX_8way_4bit - Behavioral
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

entity TB_MUX_8way_4bit is
--  Port ( );
end TB_MUX_8way_4bit;

    
architecture Behavioral of TB_MUX_8way_4bit is

component MUX_8way_4bit is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           C : in STD_LOGIC_VECTOR (3 downto 0);
           D : in STD_LOGIC_VECTOR (3 downto 0);
           E : in STD_LOGIC_VECTOR (3 downto 0);
           F : in STD_LOGIC_VECTOR (3 downto 0);
           G : in STD_LOGIC_VECTOR (3 downto 0);
           H : in STD_LOGIC_VECTOR (3 downto 0);
           Y : out STD_LOGIC_VECTOR (3 downto 0);
           Sel : in STD_LOGIC_VECTOR (2 downto 0));
end component;

signal A,B,C,D,E,F,G,H,Y : std_logic_vector (3 downto 0);
signal Sel : std_logic_vector (2 downto 0);

begin
UUT : MUX_8way_4bit PORT MAP (
    A => A,
    B => B,
    C => C,
    D => D,
    E => E,
    F => F,
    G => G,
    H => H,
    Y => Y,
    Sel => Sel);
process begin
    A <= "1100";
    B <= "1010";
    C <= "1000";
    D <= "0010";
    E <= "0000";
    F <= "0001";
    G <= "0101";
    H <= "1111";
    
    Sel <="000";
    wait for 100ns;
    
    Sel <="001";
    wait for 100ns;
    
    Sel <="010";
    wait for 100ns;
    
    Sel <="011";
    wait for 100ns;
    
    Sel <="100";
    wait for 100ns;
    
    Sel <="101";
    wait for 100ns;
    
    Sel <="110";
    wait for 100ns;
    
    Sel <="111";
    wait for 100ns;
    
   wait;

end process;

end Behavioral;
