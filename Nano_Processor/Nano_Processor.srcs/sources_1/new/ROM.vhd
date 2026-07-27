----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.05.2025 18:22:41
-- Design Name: 
-- Module Name: ROM - Behavioral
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
use ieee.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity rom is
    Port ( Address : in STD_LOGIC_VECTOR (2 downto 0);
           Data : out STD_LOGIC_VECTOR (11 downto 0));
end rom;

architecture Behavioral of rom is

type rom_type is array (0 to 6) of std_logic_vector(11 downto 0);
signal prosseser_ROM : rom_type := (

    "100010000010", -- MOVI R1,2        
    "101110000001", -- MOVI R7,1       
    "001110010000", --  r7 + r1       
    "100010000011", --     MOVI R1,3   
    "001110010000", -- r7 + r1
    "100010000000", -- r1 ->0
    "110000000110" -- jumo to line 6                         
    -- ADD  R7,R1       
     -- JZR R0,7      
    ); 

begin
Data <= prosseser_ROM(to_integer(unsigned(Address)));

end Behavioral;