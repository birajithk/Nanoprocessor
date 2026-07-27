----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.05.2025 11:55:20
-- Design Name: 
-- Module Name: TB_Add_Sub - Behavioral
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

entity TB_Add_Sub is
--  Port ( );
end TB_Add_Sub;

architecture Behavioral of TB_Add_Sub is

component Add_Sub is 
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           M : in STD_LOGIC;    -- choose add / sub
           S : out STD_LOGIC_VECTOR (3 downto 0);
           F_Reg : out STD_LOGIC_VECTOR (3 downto 0));
end component;

signal A,B,S, Flag_reg : std_logic_vector (3 downto 0);
signal M: std_logic;

begin 
    UUT: Add_Sub port map(
        A => A,
        B => B,
        M => M,
        S => S,
        F_Reg => Flag_Reg
        );

process begin
   
    -- 4+ 5
    A <= "0100";
    B <= "0101";
    M <= '0';
    wait for 100 ns;
    
   -- 7 + 7
    A <= "0111";
    B <= "0111";
    M <= '0';
    wait for 100 ns;
    
    --  7 - 1
    A <= "0111";
    B <= "0001";
    M <= '1';
    wait for 100 ns;

    -- 3 + (-3)
    A <= "0011";
    B <= "1101";
    M <= '0';
    wait for 100 ns;
    
    -- 2 - 2 
    A <= "0010";
    B <= "0010";
    M <= '1';
    wait for 100 ns;
    
    -- 1 - 2
    A <= "0001";
    B <= "0010";
    M <= '1';
    wait for 100 ns;
    
    -- (-1) + (-1)
    A <= "1111";
    B <= "1111";
    M <= '0';
    wait for 100 ns;

  
      
    -- (-7) + (-3) 
    A <= "1001";
    B <= "1101";
    M <= '0';
    wait for 100 ns;
    
    
    wait ;
end process;
end Behavioral;