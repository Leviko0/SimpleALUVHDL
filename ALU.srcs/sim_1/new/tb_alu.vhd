----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/23/2026 04:17:41 PM
-- Design Name: 
-- Module Name: tb_alu - Behavioral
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

entity tb_alu is
--  Port ( );
end tb_alu;

architecture Behavioral of tb_alu is

    component ALU
    
        Port (
        A : in STD_LOGIC_VECTOR (7 downto 0);
        B : in STD_LOGIC_VECTOR (7 downto 0);
        CarryIn : in STD_LOGIC;
        SEL : in STD_LOGIC_VECTOR (1 downto 0);
        C : out STD_LOGIC_VECTOR (7 downto 0);
        CarryOut : out STD_LOGIC
    );
    
    end component;
    
    signal t_A : STD_LOGIC_VECTOR (7 downto 0) := (others => '0');
    signal t_B : STD_LOGIC_VECTOR (7 downto 0) := (others => '0');
    signal t_CarryIn : STD_LOGIC := '0';
    signal t_SEL : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal t_C : STD_LOGIC_VECTOR (7 downto 0);
    signal t_CarryOut : STD_LOGIC;

begin

    uut: ALU port map (
        A => t_A,
        B => t_B,
        CarryIn => t_CarryIn,
        SEL => t_SEL,
        C => t_C,
        CarryOut => t_CarryOut
    );
    
    stim_proc: process
    begin
    
        t_A <= x"AA";
        t_B <= x"BB";
        t_carryIn <= '0';
        
        t_SEL <= "00"; wait for 10 ns;
        
        t_SEL <= "01"; wait for 10 ns;
        
        t_SEL <= "10"; wait for 10 ns;
        
        t_SEL <= "11"; wait for 10 ns;
        
        wait;
    
    end process; 
    

end Behavioral;
