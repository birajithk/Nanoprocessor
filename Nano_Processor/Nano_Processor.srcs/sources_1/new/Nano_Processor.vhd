----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.05.2025 17:34:03
-- Design Name: 
-- Module Name: Nano_Processor - Behavioral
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

entity Nano_Processor is
    Port ( Clk : in std_logic;
           Dis_LED : out STD_LOGIC_VECTOR (3 downto 0);
           Dis_7Seg : out STD_LOGIC_VECTOR (6 downto 0);
           Flags : out STD_LOGIC_VECTOR (1 downto 0);
           AnodeSelector : out STD_LOGIC_VECTOR (3 downto 0);
           Reset : in STD_LOGIC
         );
end Nano_Processor;

architecture Behavioral of Nano_Processor is

component Slow_Clk 
    Port ( Clk_in : in STD_LOGIC;
           Clk_out : out STD_LOGIC);
end component;

component LUT_16_7 is
    Port ( Address : in STD_LOGIC_VECTOR (3 downto 0);
           Data : out STD_LOGIC_VECTOR (6 downto 0));
end component;

component Reg_Bank 
    Port (Reg_EN : in STD_LOGIC_VECTOR (2 downto 0);
          Clk : in STD_LOGIC;
          MUX_Out : in STD_LOGIC_VECTOR (3 downto 0);
          Reset : in STD_LOGIC;
          R0_Out : out STD_LOGIC_VECTOR (3 downto 0);
          R1_Out : out STD_LOGIC_VECTOR (3 downto 0);
          R2_Out : out STD_LOGIC_VECTOR (3 downto 0);
          R3_Out : out STD_LOGIC_VECTOR (3 downto 0);
          R4_Out : out STD_LOGIC_VECTOR (3 downto 0);
          R5_Out : out STD_LOGIC_VECTOR (3 downto 0);
          R6_Out : out STD_LOGIC_VECTOR (3 downto 0);
          R7_Out : out STD_LOGIC_VECTOR (3 downto 0)
          );        
end component;

component Add_Sub 
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           M : in STD_LOGIC;
           S : out STD_LOGIC_VECTOR (3 downto 0);
           F_Reg : out STD_LOGIC_VECTOR (1 downto 0));          
end component;

component ADDER_3bit 
    Port ( A : in STD_LOGIC_VECTOR (2 downto 0);
           S : out STD_LOGIC_VECTOR (2 downto 0);
           C_out : out STD_LOGIC);
end component;

component PC 
     Port ( 
     D : in STD_LOGIC_VECTOR (2 downto 0);
     En : in STD_LOGIC;
     Reset : in STD_LOGIC;
     Clk : in STD_LOGIC;
     Q : out STD_LOGIC_VECTOR (2 downto 0));
end component;

component Instruction_Decoder 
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

component rom 
    Port ( Address : in STD_LOGIC_VECTOR (2 downto 0);
           Data : out STD_LOGIC_VECTOR (11 downto 0));
end component;

component MUX_2way_3bit 
    Port ( A : in STD_LOGIC_VECTOR (2 downto 0);
           B : in STD_LOGIC_VECTOR (2 downto 0);
           Sel : in STD_LOGIC;
           Y : out STD_LOGIC_VECTOR (2 downto 0));
end component;

component MUX_2way_4bit 
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           Sel : in STD_LOGIC;
           Y : out STD_LOGIC_VECTOR (3 downto 0));
end component;

component MUX_8way_4bit 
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

signal SlowClk_out : std_logic;
signal ADD_SUB_sele : std_logic;
signal Load_sele, Jump_Flag : std_logic;

signal Mem_Selector, Output_2_3bit_MUX ,Address_to_Jump, Output_3bit_Adder : std_logic_vector(2 downto 0);
signal Selector_8_4bit_MUX_1, Selector_8_4bit_MUX_2, Reg_EN: std_logic_vector(2 downto 0);
signal Flag_Reg : std_logic_vector (1 downto 0);
signal Instruction_Bus: std_logic_vector(11 downto 0);

signal Output_8_4bit_MUX_1,Output_8_4bit_MUX_2, Immediate_Value ,Output_2_4bit_MUX : std_logic_vector(3 downto 0);
signal R0_Out,R1_Out,R2_Out,R3_Out,R4_Out,R5_Out,R6_Out,R7_Out : std_logic_vector (3 downto 0);
signal Output_Add_Sub : std_logic_vector (3 downto 0);
begin
    
    Slow_Clk_0 : Slow_Clk PORT MAP (
        Clk_in => Clk,
        Clk_out => SlowClk_out);
        
    LUT : LUT_16_7
        port map(
            Address => R7_Out, 
            Data => Dis_7Seg 
         );
    Program_Counter : PC        
        Port map ( 
             D => Output_2_3bit_Mux,
             EN => '1',
             Reset => Reset,
             Clk => SlowClk_out,
             Q => Mem_Selector); 
            
     Program_ROM : rom
         Port map ( 
            Address => Mem_Selector,
            Data => Instruction_Bus);
     
     MUX_2_way_3_bit : MUX_2way_3bit
         Port map ( 
            A => Output_3bit_Adder,
            B => Address_to_Jump,
            Sel => Jump_Flag,
            Y => Output_2_3bit_MUX);

    Inst_Decoder : Instruction_Decoder 
        Port map (
            Instruction_Bus  => Instruction_Bus,
            Reg_Check_For_Jump => Output_8_4bit_MUX_1,
            Add_Sub_Sel => ADD_SUB_sele,
            Reg_Sel1 => Selector_8_4bit_MUX_1,
            Reg_Sel2 => Selector_8_4bit_MUX_2,
            Immeadiate_Val => Immediate_Value,
            Load_Sel => Load_sele,
            Reg_EN => Reg_EN,
            Jump_Flag => Jump_Flag,
            Address_to_Jump => Address_to_Jump);

    Reg_Bank_0 : Reg_Bank 
       Port map (
                Reg_EN => Reg_EN,
                Clk => SlowClk_out,
                MUX_Out => Output_2_4bit_MUX,
                Reset => Reset,
                R0_Out => R0_Out,
                R1_Out => R1_Out,
                R2_Out => R2_Out,
                R3_Out => R3_Out,
                R4_Out => R4_Out,
                R5_Out => R5_Out,
                R6_Out => R6_Out,
                R7_Out => R7_Out
                );
                            
    MUX_2_way_4_bit : MUX_2way_4bit 
        Port map (
            A => Output_Add_Sub,
            B => Immediate_Value,
            Sel => Load_sele,
            Y => Output_2_4bit_MUX );
   
     MUX_8_way_4_bit_1 : MUX_8way_4bit 
        Port map (
             A => R0_Out,
             B => R1_Out,
             C => R2_Out,
             D => R3_Out,
             E => R4_Out,
             F => R5_Out,
             G => R6_Out,
             H => R7_Out,
             Sel => Selector_8_4bit_MUX_1,
             Y => Output_8_4bit_MUX_1 );
            
     MUX_8_way_4_bit_2 : MUX_8way_4bit 
       Port map (
             A => R0_Out,
             B => R1_Out,
             C => R2_Out,
             D => R3_Out,
             E => R4_Out,
             F => R5_Out,
             G => R6_Out,
             H => R7_Out,
             Sel => Selector_8_4bit_MUX_2,
             Y => Output_8_4bit_MUX_2);                     

            
     ADD_SUB_UNIT : Add_Sub 
        Port map ( 
            A => Output_8_4bit_MUX_1,
            B => Output_8_4bit_MUX_2,
            M => ADD_SUB_sele,
            S => Output_Add_Sub,
            F_Reg => Flag_Reg);   
           
     Adder_3_bit_0 : ADDER_3bit 
        Port map (
            A => Mem_Selector,
            S => Output_3bit_Adder );                 
 
Dis_LED <= R7_Out;
Flags <= Flag_Reg;                 
 AnodeSelector <= "1110";
end Behavioral;