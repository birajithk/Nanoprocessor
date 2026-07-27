----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 15.05.2025 11:46:36
-- Design Name: 
-- Module Name: tri_state_buffer - Behavioral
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

entity tri_state_buffer is
    Port ( D : in STD_LOGIC_vector (2 downto 0);
           En : in STD_LOGIC;
           Y : out STD_LOGIC_vector (2 downto 0) );
end tri_state_buffer;

architecture Behavioral of tri_state_buffer is

begin
process (D,En)
begin 
    if En = '1' then
        Y <= D;
    else
        Y <= "ZZZ";
    end if;
end process;


end Behavioral;
