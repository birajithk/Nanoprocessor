----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.05.2025 17:53:55
-- Design Name: 
-- Module Name: TB_Nano_Processor - Behavioral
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

entity TB_Nano_Processor is
--  Port ( );
end TB_Nano_Processor;

architecture Behavioral of TB_Nano_Processor is

component Nano_Processor
     Port ( Clk : in std_logic;
          Dis_LED : out STD_LOGIC_VECTOR (3 downto 0);
          Dis_7Seg : out STD_LOGIC_VECTOR (6 downto 0);
          Flags : out STD_LOGIC_VECTOR (1 downto 0);
          AnodeSelector : out STD_LOGIC_VECTOR (3 downto 0);
          Reset : in STD_LOGIC
        );
end component;

signal Clk : std_logic := '0';
signal Reset : std_logic;
signal Flags : std_logic_vector (1 downto 0);
signal Dis_LED, AnodeSelector : std_logic_vector (3 downto 0); 
signal Dis_7Seg : std_logic_vector (6 downto 0);

begin
    UUT : NANO_PROCESSOR 
        port map (
            Clk => Clk,
            Reset => Reset,
            Dis_LED => Dis_LED,
            Dis_7Seg => Dis_7Seg,
            Flags => Flags,
            AnodeSelector => AnodeSelector
           );
            
 process begin 
                Clk <= not Clk;
                wait for 5 ns;
            end process;
            
            process begin 
                Reset <= '1';
                wait for 100 ns;
                
                Reset <= '0';
                wait;
            end process;       
            
            end Behavioral;
