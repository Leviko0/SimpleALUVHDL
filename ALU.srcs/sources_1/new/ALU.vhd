----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/23/2026 03:00:21 PM
-- Design Name: 
-- Module Name: ALU - Behavioral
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

entity ALU is
--  Port ( );
    Port (
        A : in STD_LOGIC_VECTOR (7 downto 0);
        B : in STD_LOGIC_VECTOR (7 downto 0);
        CarryIn : in STD_LOGIC;
        SEL : in STD_LOGIC_VECTOR (1 downto 0);
        C : out STD_LOGIC_VECTOR (7 downto 0);
        CarryOut : out STD_LOGIC
    );
end ALU;

architecture Behavioral of ALU is
component mux
    Port ( A : in STD_LOGIC_VECTOR (7 downto 0);
           B : in STD_LOGIC_VECTOR (7 downto 0);
           C : in STD_LOGIC_VECTOR (7 downto 0);
           D : in STD_LOGIC_VECTOR (7 downto 0);
           SEL : in STD_LOGIC_VECTOR (1 downto 0);
           E : out STD_LOGIC_VECTOR (7 downto 0));
end component;

component adder8bit
    Port ( 
    A : in STD_LOGIC_VECTOR (7 downto 0);
    B : in STD_LOGIC_VECTOR (7 downto 0);
    CarryIn : in STD_LOGIC;
    Sum : out STD_LOGIC_VECTOR (7 downto 0);
    CarryOut : out STD_LOGIC
    );
end component;

component logic_unit
    Port (
        A : in STD_LOGIC_VECTOR (7 downto 0);
        B : in STD_LOGIC_VECTOR (7 downto 0);
        res_and : out STD_LOGIC_VECTOR (7 downto 0);
        res_or : out STD_LOGIC_VECTOR (7 downto 0);
        res_not : out STD_LOGIC_VECTOR (7 downto 0)
    );
end component;

signal wire_sum : STD_LOGIC_VECTOR (7 downto 0);
signal wire_and : STD_LOGIC_VECTOR (7 downto 0);
signal wire_or : STD_LOGIC_VECTOR (7 downto 0);
signal wire_not : STD_LOGIC_VECtOR (7 downto 0);

begin
    ADDER_INST: adder8bit port map (
        A => A, B => B, CarryIn => CarryIn, Sum => wire_sum, CarryOut => CarryOut
    );
    
    LOGIC_INST: logic_unit port map (
        A => A, B => B, res_and => wire_and, res_or => wire_or, res_not => wire_not
    );
    
    MUX_INST: mux port map (
        A => wire_sum, B => wire_and, C => wire_or, D => wire_not, SEL => SEL, E => C
    );
    
    

end Behavioral;
