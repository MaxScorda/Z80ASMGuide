-- =============================================================================
-- Z80ASMGuide - Refresh dati tabella Instructions
-- RE-RUN SAFE: cancella i record esistenti e li ricrea
-- NON elimina il database ne' il file .mdf (solo i dati in Instructions)
-- =============================================================================
-- Uso (CMD):
--   sqllocaldb start MSSQLLocalDB
--   sqlcmd -S "(localdb)\MSSQLLocalDB" -i "D:\Progetti\Other\C++\Z80ASMGuide\Database\RefreshInstructions.sql"
-- =============================================================================

USE [Z80ASMGuide];
GO

-- Se la tabella non esiste, creala
IF OBJECT_ID(N'dbo.Instructions', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Instructions (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Instruction NVARCHAR(48) NOT NULL,
        Opcode NVARCHAR(48) NOT NULL,
        Size TINYINT NOT NULL,
        TimingZ80 NVARCHAR(12) NULL,
        TimingZ80M1 NVARCHAR(12) NULL,
        TimingR800 NVARCHAR(12) NULL,
        TimingR800Wait NVARCHAR(12) NULL,
        Description NVARCHAR(MAX) NULL,
        UsageExamples NVARCHAR(MAX) NULL,
        Category NVARCHAR(30) NULL,
        FlagsAffected NVARCHAR(20) NULL
    );
    CREATE INDEX IX_Instructions_Instruction ON dbo.Instructions(Instruction);
    CREATE INDEX IX_Instructions_Opcode ON dbo.Instructions(Opcode);
    CREATE INDEX IX_Instructions_Category ON dbo.Instructions(Category);
END
GO

-- Cancella tutti i record (mantiene la tabella e gli indici)
DELETE FROM dbo.Instructions;
GO

-- Reset IDENTITY cosi' gli Id ripartono da 1
DBCC CHECKIDENT ('dbo.Instructions', RESEED, 0);
GO

-- Ricrea tutti i dati
INSERT INTO dbo.Instructions (Instruction, Opcode, Size, TimingZ80, TimingZ80M1, TimingR800, TimingR800Wait, Category, Description, UsageExamples, FlagsAffected) VALUES
(N'ADC A,(HL)', N'8E', 1, N'7', N'8', N'2', N'4', N'Arithmetic', N'A = A + (HL) + Carry.', N'ADC A,(HL)', N'SZHPPNC'),
(N'ADC A,(IX+o)', N'DD 8E o', 3, N'19', N'21', N'5', N'7', N'Arithmetic', N'A = A + (IX+o) + Carry.', N'ADC A,(IX+5)', N'SZHPPNC'),
(N'ADC A,(IY+o)', N'FD 8E o', 3, N'19', N'21', N'5', N'7', N'Arithmetic', N'A = A + (IY+o) + Carry.', N'ADC A,(IY-2)', N'SZHPPNC'),
(N'ADC A,n', N'CE n', 2, N'7', N'8', N'2', N'2', N'Arithmetic', N'A = A + n + Carry.', N'ADC A,01h', N'SZHPPNC'),
(N'ADC A,A', N'8F', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + A + Carry.', N'ADC A,A', N'SZHPPNC'),
(N'ADC A,B', N'88', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + B + Carry.', N'ADC A,B', N'SZHPPNC'),
(N'ADC A,C', N'89', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + C + Carry.', N'ADC A,C', N'SZHPPNC'),
(N'ADC A,D', N'8A', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + D + Carry.', N'ADC A,D', N'SZHPPNC'),
(N'ADC A,E', N'8B', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + E + Carry.', N'ADC A,E', N'SZHPPNC'),
(N'ADC A,H', N'8C', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + H + Carry.', N'ADC A,H', N'SZHPPNC'),
(N'ADC A,L', N'8D', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + L + Carry.', N'ADC A,L', N'SZHPPNC'),
(N'ADC HL,BC', N'ED 4A', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'HL = HL + BC + Carry.', N'ADC HL,BC', N'SZHPPNC'),
(N'ADC HL,DE', N'ED 5A', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'HL = HL + DE + Carry.', N'ADC HL,DE', N'SZHPPNC'),
(N'ADC HL,HL', N'ED 6A', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'HL = HL + HL + Carry.', N'ADC HL,HL', N'SZHPPNC'),
(N'ADC HL,SP', N'ED 7A', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'HL = HL + SP + Carry.', N'ADC HL,SP', N'SZHPPNC'),
(N'ADD A,(HL)', N'86', 1, N'7', N'8', N'2', N'4', N'Arithmetic', N'A = A + (HL).', N'ADD A,(HL)', N'SZHPPNC'),
(N'ADD A,(IX+o)', N'DD 86 o', 3, N'19', N'21', N'5', N'7', N'Arithmetic', N'A = A + (IX+o).', N'ADD A,(IX+0)', N'SZHPPNC'),
(N'ADD A,(IY+o)', N'FD 86 o', 3, N'19', N'21', N'5', N'7', N'Arithmetic', N'A = A + (IY+o).', N'ADD A,(IY+1)', N'SZHPPNC'),
(N'ADD A,n', N'C6 n', 2, N'7', N'8', N'2', N'2', N'Arithmetic', N'A = A + n.', N'ADD A,10h', N'SZHPPNC'),
(N'ADD A,A', N'87', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + A.', N'ADD A,A', N'SZHPPNC'),
(N'ADD A,B', N'80', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + B.', N'ADD A,B', N'SZHPPNC'),
(N'ADD A,C', N'81', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + C.', N'ADD A,C', N'SZHPPNC'),
(N'ADD A,D', N'82', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + D.', N'ADD A,D', N'SZHPPNC'),
(N'ADD A,E', N'83', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + E.', N'ADD A,E', N'SZHPPNC'),
(N'ADD A,H', N'84', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + H.', N'ADD A,H', N'SZHPPNC'),
(N'ADD A,L', N'85', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A + L.', N'ADD A,L', N'SZHPPNC'),
(N'ADD HL,BC', N'09', 1, N'11', N'12', N'1', N'1', N'Arithmetic', N'HL = HL + BC.', N'ADD HL,BC', N'--H--NC'),
(N'ADD HL,DE', N'19', 1, N'11', N'12', N'1', N'1', N'Arithmetic', N'HL = HL + DE.', N'ADD HL,DE', N'--H--NC'),
(N'ADD HL,HL', N'29', 1, N'11', N'12', N'1', N'1', N'Arithmetic', N'HL = HL + HL.', N'ADD HL,HL', N'--H--NC'),
(N'ADD HL,SP', N'39', 1, N'11', N'12', N'1', N'1', N'Arithmetic', N'HL = HL + SP.', N'ADD HL,SP', N'--H--NC'),
(N'ADD IX,BC', N'DD 09', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'IX = IX + BC.', N'ADD IX,BC', N'--H--NC'),
(N'ADD IX,DE', N'DD 19', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'IX = IX + DE.', N'ADD IX,DE', N'--H--NC'),
(N'ADD IX,IX', N'DD 29', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'IX = IX + IX.', N'ADD IX,IX', N'--H--NC'),
(N'ADD IX,SP', N'DD 39', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'IX = IX + SP.', N'ADD IX,SP', N'--H--NC'),
(N'ADD IY,BC', N'FD 09', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'IY = IY + BC.', N'ADD IY,BC', N'--H--NC'),
(N'ADD IY,DE', N'FD 19', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'IY = IY + DE.', N'ADD IY,DE', N'--H--NC'),
(N'ADD IY,IY', N'FD 29', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'IY = IY + IY.', N'ADD IY,IY', N'--H--NC'),
(N'ADD IY,SP', N'FD 39', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'IY = IY + SP.', N'ADD IY,SP', N'--H--NC'),
(N'AND (HL)', N'A6', 1, N'7', N'8', N'2', N'4', N'Logic', N'A = A AND (HL).', N'AND (HL)', N'SZHPPNC'),
(N'AND n', N'E6 n', 2, N'7', N'8', N'2', N'2', N'Logic', N'A = A AND n.', N'AND 0Fh', N'SZHPPNC'),
(N'AND A', N'A7', 1, N'4', N'5', N'1', N'1', N'Logic', N'A = A AND A.', N'AND A', N'SZHPPNC'),
(N'AND B', N'A0', 1, N'4', N'5', N'1', N'1', N'Logic', N'A = A AND B.', N'AND B', N'SZHPPNC'),
(N'AND C', N'A1', 1, N'4', N'5', N'1', N'1', N'Logic', N'A = A AND C.', N'AND C', N'SZHPPNC'),
(N'BIT 0,(HL)', N'CB 46', 2, N'12', N'13', N'3', N'3', N'Bit', N'Test bit 0 di (HL).', N'BIT 0,(HL)', N'*Z*H*P*-'),
(N'BIT 7,(HL)', N'CB 7E', 2, N'12', N'13', N'3', N'3', N'Bit', N'Test bit 7 di (HL).', N'BIT 7,(HL)', N'*Z*H*P*-'),
(N'BIT 0,A', N'CB 47', 2, N'8', N'9', N'2', N'2', N'Bit', N'Test bit 0 di A.', N'BIT 0,A', N'*Z*H*P*-'),
(N'BIT 7,A', N'CB 7F', 2, N'8', N'9', N'2', N'2', N'Bit', N'Test bit 7 di A.', N'BIT 7,A', N'*Z*H*P*-'),
(N'CALL NN', N'CD nn', 3, N'17', N'18', N'5', N'5', N'Jump', N'Chiama subroutine a NN.', N'CALL 1234h', N'------'),
(N'CALL C,NN', N'DC nn', 3, N'17/10', N'18/11', N'5/3', N'5/3', N'Jump', N'Call se Carry.', N'CALL C,Error', N'------'),
(N'CALL NC,NN', N'D4 nn', 3, N'17/10', N'18/11', N'5/3', N'5/3', N'Jump', N'Call se non Carry.', N'CALL NC,Ok', N'------'),
(N'CALL Z,NN', N'CC nn', 3, N'17/10', N'18/11', N'5/3', N'5/3', N'Jump', N'Call se Zero.', N'CALL Z,Found', N'------'),
(N'CALL NZ,NN', N'C4 nn', 3, N'17/10', N'18/11', N'5/3', N'5/3', N'Jump', N'Call se non Zero.', N'CALL NZ,Loop', N'------'),
(N'CCF', N'3F', 1, N'4', N'5', N'1', N'1', N'Control', N'Complement Carry.', N'CCF', N'--H--NC'),
(N'CPL', N'2F', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = NOT A.', N'CPL', N'--1--1-'),
(N'DAA', N'27', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'Decimal Adjust.', N'DAA', N'SZHPPNC'),
(N'DI', N'F3', 1, N'4', N'5', N'1', N'1', N'Control', N'Disable Interrupts.', N'DI', N'------'),
(N'EI', N'FB', 1, N'4', N'5', N'1', N'1', N'Control', N'Enable Interrupts.', N'EI', N'------'),
(N'EX (SP),HL', N'E3', 1, N'19', N'20', N'5', N'5', N'Exchange', N'Swap HL <-> (SP).', N'EX (SP),HL', N'------'),
(N'EX AF,AF''', N'08', 1, N'4', N'5', N'1', N'1', N'Exchange', N'Swap AF <-> AF''.', N'EX AF,AF''', N'------'),
(N'EX DE,HL', N'EB', 1, N'4', N'5', N'1', N'1', N'Exchange', N'Swap DE <-> HL.', N'EX DE,HL', N'------'),
(N'EXX', N'D9', 1, N'4', N'5', N'1', N'1', N'Exchange', N'Swap BC/DE/HL alternate.', N'EXX', N'------'),
(N'HALT', N'76', 1, N'4', N'5', N'1', N'1', N'Control', N'Halt CPU.', N'HALT', N'------'),
(N'IM 0', N'ED 46', 2, N'8', N'9', N'2', N'2', N'Control', N'Interrupt Mode 0.', N'IM 0', N'------'),
(N'IM 1', N'ED 56', 2, N'8', N'9', N'2', N'2', N'Control', N'Interrupt Mode 1.', N'IM 1', N'------'),
(N'IM 2', N'ED 5E', 2, N'8', N'9', N'2', N'2', N'Control', N'Interrupt Mode 2.', N'IM 2', N'------'),
(N'NEG', N'ED 44', 2, N'8', N'9', N'2', N'2', N'Arithmetic', N'A = -A.', N'NEG', N'SZHPPNC'),
(N'NOP', N'00', 1, N'4', N'5', N'1', N'1', N'Control', N'No Operation.', N'NOP', N'------'),
(N'SCF', N'37', 1, N'4', N'5', N'1', N'1', N'Control', N'Set Carry.', N'SCF', N'--0--01'),
(N'CP (HL)', N'BE', 1, N'7', N'8', N'2', N'4', N'Arithmetic', N'Confronta A con (HL).', N'CP (HL)', N'SZHPPNC'),
(N'CP n', N'FE n', 2, N'7', N'8', N'2', N'2', N'Arithmetic', N'Confronta A con n.', N'CP 00h', N'SZHPPNC'),
(N'CP A', N'BF', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'Confronta A con A.', N'CP A', N'SZHPPNC'),
(N'CP B', N'B8', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'Confronta A con B.', N'CP B', N'SZHPPNC'),
(N'CPD', N'ED A9', 2, N'16', N'17', N'4', N'4', N'Block', N'CP (HL), HL--, BC--.', N'CPD', N'SZHPPN*'),
(N'CPDR', N'ED B9', 2, N'21/16', N'22/17', N'5/4', N'5/4', N'Block', N'CPD ripetuto.', N'CPDR', N'SZHPPN*'),
(N'CPI', N'ED A1', 2, N'16', N'17', N'4', N'4', N'Block', N'CP (HL), HL++, BC--.', N'CPI', N'SZHPPN*'),
(N'CPIR', N'ED B1', 2, N'21/16', N'22/17', N'5/4', N'5/4', N'Block', N'CPI ripetuto.', N'CPIR', N'SZHPPN*'),
(N'DEC (HL)', N'35', 1, N'11', N'12', N'3', N'4', N'Arithmetic', N'(HL)--.', N'DEC (HL)', N'SZHPPN*'),
(N'DEC A', N'3D', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A--.', N'DEC A', N'SZHPPN*'),
(N'DEC B', N'05', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'B--.', N'DEC B', N'SZHPPN*'),
(N'DEC C', N'0D', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'C--.', N'DEC C', N'SZHPPN*'),
(N'DEC BC', N'0B', 1, N'6', N'7', N'1', N'1', N'Arithmetic', N'BC--.', N'DEC BC', N'------'),
(N'DEC HL', N'2B', 1, N'6', N'7', N'1', N'1', N'Arithmetic', N'HL--.', N'DEC HL', N'------'),
(N'DEC IX', N'DD 2B', 2, N'10', N'11', N'2', N'2', N'Arithmetic', N'IX--.', N'DEC IX', N'------'),
(N'DEC IY', N'FD 2B', 2, N'10', N'11', N'2', N'2', N'Arithmetic', N'IY--.', N'DEC IY', N'------'),
(N'INC (HL)', N'34', 1, N'11', N'12', N'3', N'4', N'Arithmetic', N'(HL)++.', N'INC (HL)', N'SZHPPN*'),
(N'INC A', N'3C', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A++.', N'INC A', N'SZHPPN*'),
(N'INC B', N'04', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'B++.', N'INC B', N'SZHPPN*'),
(N'INC C', N'0C', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'C++.', N'INC C', N'SZHPPN*'),
(N'INC BC', N'03', 1, N'6', N'7', N'1', N'1', N'Arithmetic', N'BC++.', N'INC BC', N'------'),
(N'INC HL', N'23', 1, N'6', N'7', N'1', N'1', N'Arithmetic', N'HL++.', N'INC HL', N'------'),
(N'INC IX', N'DD 23', 2, N'10', N'11', N'2', N'2', N'Arithmetic', N'IX++.', N'INC IX', N'------'),
(N'INC IY', N'FD 23', 2, N'10', N'11', N'2', N'2', N'Arithmetic', N'IY++.', N'INC IY', N'------'),
(N'DJNZ d', N'10 d', 2, N'13/8', N'14/9', N'3/2', N'3/2', N'Jump', N'B--, jump se B!=0.', N'DJNZ Loop', N'------'),
(N'JP NN', N'C3 nn', 3, N'10', N'11', N'3', N'3', N'Jump', N'Jump assoluto.', N'JP 1234h', N'------'),
(N'JP (HL)', N'E9', 1, N'4', N'5', N'1', N'1', N'Jump', N'Jump (HL).', N'JP (HL)', N'------'),
(N'JP (IX)', N'DD E9', 2, N'8', N'9', N'2', N'2', N'Jump', N'Jump (IX).', N'JP (IX)', N'------'),
(N'JP (IY)', N'FD E9', 2, N'8', N'9', N'2', N'2', N'Jump', N'Jump (IY).', N'JP (IY)', N'------'),
(N'JP C,NN', N'DA nn', 3, N'10', N'11', N'3', N'3', N'Jump', N'Jump se Carry.', N'JP C,Addr', N'------'),
(N'JP NC,NN', N'D2 nn', 3, N'10', N'11', N'3', N'3', N'Jump', N'Jump se non Carry.', N'JP NC,Addr', N'------'),
(N'JP Z,NN', N'CA nn', 3, N'10', N'11', N'3', N'3', N'Jump', N'Jump se Zero.', N'JP Z,Addr', N'------'),
(N'JP NZ,NN', N'C2 nn', 3, N'10', N'11', N'3', N'3', N'Jump', N'Jump se non Zero.', N'JP NZ,Addr', N'------'),
(N'JR d', N'18 d', 2, N'12', N'13', N'3', N'3', N'Jump', N'Jump relativo.', N'JR Skip', N'------'),
(N'JR C,d', N'38 d', 2, N'12/7', N'13/8', N'3/2', N'3/2', N'Jump', N'JR se Carry.', N'JR C,Label', N'------'),
(N'JR NC,d', N'30 d', 2, N'12/7', N'13/8', N'3/2', N'3/2', N'Jump', N'JR se non Carry.', N'JR NC,Label', N'------'),
(N'JR Z,d', N'28 d', 2, N'12/7', N'13/8', N'3/2', N'3/2', N'Jump', N'JR se Zero.', N'JR Z,Label', N'------'),
(N'JR NZ,d', N'20 d', 2, N'12/7', N'13/8', N'3/2', N'3/2', N'Jump', N'JR se non Zero.', N'JR NZ,Label', N'------'),
(N'LD (BC),A', N'02', 1, N'7', N'8', N'2', N'2', N'Load', N'(BC)=A.', N'LD (BC),A', N'------'),
(N'LD (DE),A', N'12', 1, N'7', N'8', N'2', N'2', N'Load', N'(DE)=A.', N'LD (DE),A', N'------'),
(N'LD (HL),n', N'36 n', 2, N'10', N'11', N'3', N'3', N'Load', N'(HL)=n.', N'LD (HL),00h', N'------'),
(N'LD (HL),A', N'77', 1, N'7', N'8', N'2', N'2', N'Load', N'(HL)=A.', N'LD (HL),A', N'------'),
(N'LD (NN),A', N'32 nn', 3, N'13', N'14', N'4', N'4', N'Load', N'(NN)=A.', N'LD (4000h),A', N'------'),
(N'LD (NN),HL', N'22 nn', 3, N'16', N'17', N'4', N'4', N'Load', N'(NN)=HL.', N'LD (6000h),HL', N'------'),
(N'LD A,(BC)', N'0A', 1, N'7', N'8', N'2', N'2', N'Load', N'A=(BC).', N'LD A,(BC)', N'------'),
(N'LD A,(DE)', N'1A', 1, N'7', N'8', N'2', N'2', N'Load', N'A=(DE).', N'LD A,(DE)', N'------'),
(N'LD A,(HL)', N'7E', 1, N'7', N'8', N'2', N'2', N'Load', N'A=(HL).', N'LD A,(HL)', N'------'),
(N'LD A,(NN)', N'3A nn', 3, N'13', N'14', N'4', N'4', N'Load', N'A=(NN).', N'LD A,(4000h)', N'------'),
(N'LD A,n', N'3E n', 2, N'7', N'8', N'2', N'2', N'Load', N'A=n.', N'LD A,00h', N'------'),
(N'LD A,B', N'78', 1, N'4', N'5', N'1', N'1', N'Load', N'A=B.', N'LD A,B', N'------'),
(N'LD A,C', N'79', 1, N'4', N'5', N'1', N'1', N'Load', N'A=C.', N'LD A,C', N'------'),
(N'LD B,n', N'06 n', 2, N'7', N'8', N'2', N'2', N'Load', N'B=n.', N'LD B,10', N'------'),
(N'LD B,A', N'47', 1, N'4', N'5', N'1', N'1', N'Load', N'B=A.', N'LD B,A', N'------'),
(N'LD BC,NN', N'01 nn', 3, N'10', N'11', N'3', N'3', N'Load', N'BC=NN.', N'LD BC,1234h', N'------'),
(N'LD DE,NN', N'11 nn', 3, N'10', N'11', N'3', N'3', N'Load', N'DE=NN.', N'LD DE,8000h', N'------'),
(N'LD HL,NN', N'21 nn', 3, N'10', N'11', N'3', N'3', N'Load', N'HL=NN.', N'LD HL,4000h', N'------'),
(N'LD HL,(NN)', N'2A nn', 3, N'16', N'17', N'4', N'4', N'Load', N'HL=(NN).', N'LD HL,(6000h)', N'------'),
(N'LD IX,NN', N'DD 21 nn', 4, N'14', N'15', N'4', N'4', N'Load', N'IX=NN.', N'LD IX,9000h', N'------'),
(N'LD IY,NN', N'FD 21 nn', 4, N'14', N'15', N'4', N'4', N'Load', N'IY=NN.', N'LD IY,A000h', N'------'),
(N'LD SP,HL', N'F9', 1, N'6', N'7', N'1', N'1', N'Load', N'SP=HL.', N'LD SP,HL', N'------'),
(N'LD SP,NN', N'31 nn', 3, N'10', N'11', N'3', N'3', N'Load', N'SP=NN.', N'LD SP,FFFFh', N'------'),
(N'LDI', N'ED A0', 2, N'16', N'17', N'4', N'4', N'Block', N'(DE)=(HL), DE++,HL++,BC--.', N'LDI', N'--0H*N0'),
(N'LDIR', N'ED B0', 2, N'21/16', N'22/17', N'5/4', N'5/4', N'Block', N'LDI finché BC=0.', N'LDIR', N'--0H0N0'),
(N'LDD', N'ED A8', 2, N'16', N'17', N'4', N'4', N'Block', N'(DE)=(HL), DE--,HL--,BC--.', N'LDD', N'--0H*N0'),
(N'LDDR', N'ED B8', 2, N'21/16', N'22/17', N'5/4', N'5/4', N'Block', N'LDD finché BC=0.', N'LDDR', N'--0H0N0'),
(N'OR (HL)', N'B6', 1, N'7', N'8', N'2', N'4', N'Logic', N'A = A OR (HL).', N'OR (HL)', N'SZHPPNC'),
(N'OR n', N'F6 n', 2, N'7', N'8', N'2', N'2', N'Logic', N'A = A OR n.', N'OR 80h', N'SZHPPNC'),
(N'OR A', N'B7', 1, N'4', N'5', N'1', N'1', N'Logic', N'A = A OR A.', N'OR A', N'SZHPPNC'),
(N'OR B', N'B0', 1, N'4', N'5', N'1', N'1', N'Logic', N'A = A OR B.', N'OR B', N'SZHPPNC'),
(N'XOR A', N'AF', 1, N'4', N'5', N'1', N'1', N'Logic', N'A = 0.', N'XOR A', N'SZHPPNC'),
(N'XOR B', N'A8', 1, N'4', N'5', N'1', N'1', N'Logic', N'A = A XOR B.', N'XOR B', N'SZHPPNC'),
(N'SUB (HL)', N'96', 1, N'7', N'8', N'2', N'4', N'Arithmetic', N'A = A - (HL).', N'SUB (HL)', N'SZHPPNC'),
(N'SUB n', N'D6 n', 2, N'7', N'8', N'2', N'2', N'Arithmetic', N'A = A - n.', N'SUB 01h', N'SZHPPNC'),
(N'SUB A', N'97', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = 0.', N'SUB A', N'SZHPPNC'),
(N'SUB B', N'90', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A - B.', N'SUB B', N'SZHPPNC'),
(N'SBC A,(HL)', N'9E', 1, N'7', N'8', N'2', N'4', N'Arithmetic', N'A = A - (HL) - C.', N'SBC A,(HL)', N'SZHPPNC'),
(N'SBC A,n', N'DE n', 2, N'7', N'8', N'2', N'2', N'Arithmetic', N'A = A - n - C.', N'SBC A,00h', N'SZHPPNC'),
(N'SBC A,B', N'98', 1, N'4', N'5', N'1', N'1', N'Arithmetic', N'A = A - B - C.', N'SBC A,B', N'SZHPPNC'),
(N'SBC HL,BC', N'ED 42', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'HL = HL - BC - C.', N'SBC HL,BC', N'SZHPPNC'),
(N'SBC HL,DE', N'ED 52', 2, N'15', N'17', N'2', N'2', N'Arithmetic', N'HL = HL - DE - C.', N'SBC HL,DE', N'SZHPPNC'),
(N'PUSH AF', N'F5', 1, N'11', N'12', N'3', N'3', N'Stack', N'Push AF.', N'PUSH AF', N'------'),
(N'PUSH BC', N'C5', 1, N'11', N'12', N'3', N'3', N'Stack', N'Push BC.', N'PUSH BC', N'------'),
(N'PUSH DE', N'D5', 1, N'11', N'12', N'3', N'3', N'Stack', N'Push DE.', N'PUSH DE', N'------'),
(N'PUSH HL', N'E5', 1, N'11', N'12', N'3', N'3', N'Stack', N'Push HL.', N'PUSH HL', N'------'),
(N'PUSH IX', N'DD E5', 2, N'15', N'16', N'4', N'4', N'Stack', N'Push IX.', N'PUSH IX', N'------'),
(N'PUSH IY', N'FD E5', 2, N'15', N'16', N'4', N'4', N'Stack', N'Push IY.', N'PUSH IY', N'------'),
(N'POP AF', N'F1', 1, N'10', N'11', N'3', N'3', N'Stack', N'Pop AF.', N'POP AF', N'------'),
(N'POP BC', N'C1', 1, N'10', N'11', N'3', N'3', N'Stack', N'Pop BC.', N'POP BC', N'------'),
(N'POP DE', N'D1', 1, N'10', N'11', N'3', N'3', N'Stack', N'Pop DE.', N'POP DE', N'------'),
(N'POP HL', N'E1', 1, N'10', N'11', N'3', N'3', N'Stack', N'Pop HL.', N'POP HL', N'------'),
(N'POP IX', N'DD E1', 2, N'14', N'15', N'4', N'4', N'Stack', N'Pop IX.', N'POP IX', N'------'),
(N'POP IY', N'FD E1', 2, N'14', N'15', N'4', N'4', N'Stack', N'Pop IY.', N'POP IY', N'------'),
(N'RET', N'C9', 1, N'10', N'11', N'3', N'3', N'Jump', N'Return.', N'RET', N'------'),
(N'RET C', N'D8', 1, N'11/5', N'12/6', N'3/1', N'3/1', N'Jump', N'Return se Carry.', N'RET C', N'------'),
(N'RET NC', N'D0', 1, N'11/5', N'12/6', N'3/1', N'3/1', N'Jump', N'Return se non Carry.', N'RET NC', N'------'),
(N'RET Z', N'C8', 1, N'11/5', N'12/6', N'3/1', N'3/1', N'Jump', N'Return se Zero.', N'RET Z', N'------'),
(N'RET NZ', N'C0', 1, N'11/5', N'12/6', N'3/1', N'3/1', N'Jump', N'Return se non Zero.', N'RET NZ', N'------'),
(N'RETI', N'ED 4D', 2, N'14', N'15', N'4', N'4', N'Jump', N'Return from interrupt.', N'RETI', N'------'),
(N'RETN', N'ED 45', 2, N'14', N'15', N'4', N'4', N'Jump', N'Return from NMI.', N'RETN', N'------'),
(N'RST 00h', N'C7', 1, N'11', N'12', N'3', N'3', N'Jump', N'Restart 0000h.', N'RST 00h', N'------'),
(N'RST 08h', N'CF', 1, N'11', N'12', N'3', N'3', N'Jump', N'Restart 0008h.', N'RST 08h', N'------'),
(N'RST 10h', N'D7', 1, N'11', N'12', N'3', N'3', N'Jump', N'Restart 0010h.', N'RST 10h', N'------'),
(N'RST 18h', N'DF', 1, N'11', N'12', N'3', N'3', N'Jump', N'Restart 0018h.', N'RST 18h', N'------'),
(N'RST 20h', N'E7', 1, N'11', N'12', N'3', N'3', N'Jump', N'Restart 0020h.', N'RST 20h', N'------'),
(N'RST 28h', N'EF', 1, N'11', N'12', N'3', N'3', N'Jump', N'Restart 0028h.', N'RST 28h', N'------'),
(N'RST 30h', N'F7', 1, N'11', N'12', N'3', N'3', N'Jump', N'Restart 0030h.', N'RST 30h', N'------'),
(N'RST 38h', N'FF', 1, N'11', N'12', N'3', N'3', N'Jump', N'Restart 0038h.', N'RST 38h', N'------'),
(N'RLA', N'17', 1, N'4', N'5', N'1', N'1', N'Rotate', N'Rotate Left A through C.', N'RLA', N'--0--0C'),
(N'RLCA', N'07', 1, N'4', N'5', N'1', N'1', N'Rotate', N'Rotate Left A circular.', N'RLCA', N'--0--0C'),
(N'RRA', N'1F', 1, N'4', N'5', N'1', N'1', N'Rotate', N'Rotate Right A through C.', N'RRA', N'--0--0C'),
(N'RRCA', N'0F', 1, N'4', N'5', N'1', N'1', N'Rotate', N'Rotate Right A circular.', N'RRCA', N'--0--0C'),
(N'RLC A', N'CB 07', 2, N'8', N'9', N'2', N'2', N'Rotate', N'RLC A.', N'RLC A', N'SZHPPNC'),
(N'RLC (HL)', N'CB 06', 2, N'15', N'16', N'4', N'4', N'Rotate', N'RLC (HL).', N'RLC (HL)', N'SZHPPNC'),
(N'SLA A', N'CB 27', 2, N'8', N'9', N'2', N'2', N'Rotate', N'SLA A.', N'SLA A', N'SZHPPNC'),
(N'SRA A', N'CB 2F', 2, N'8', N'9', N'2', N'2', N'Rotate', N'SRA A.', N'SRA A', N'SZHPPNC'),
(N'SRL A', N'CB 3F', 2, N'8', N'9', N'2', N'2', N'Rotate', N'SRL A.', N'SRL A', N'SZHPPNC'),
(N'RLD', N'ED 6F', 2, N'18', N'19', N'5', N'5', N'Rotate', N'RLD A/(HL).', N'RLD', N'SZHPPN*'),
(N'RRD', N'ED 67', 2, N'18', N'19', N'5', N'5', N'Rotate', N'RRD A/(HL).', N'RRD', N'SZHPPN*'),
(N'SET 0,A', N'CB C7', 2, N'8', N'9', N'2', N'2', N'Bit', N'Set bit 0 di A.', N'SET 0,A', N'------'),
(N'SET 7,A', N'CB FF', 2, N'8', N'9', N'2', N'2', N'Bit', N'Set bit 7 di A.', N'SET 7,A', N'------'),
(N'SET 0,(HL)', N'CB C6', 2, N'15', N'16', N'4', N'4', N'Bit', N'Set bit 0 di (HL).', N'SET 0,(HL)', N'------'),
(N'RES 0,A', N'CB 87', 2, N'8', N'9', N'2', N'2', N'Bit', N'Reset bit 0 di A.', N'RES 0,A', N'------'),
(N'RES 7,A', N'CB BF', 2, N'8', N'9', N'2', N'2', N'Bit', N'Reset bit 7 di A.', N'RES 7,A', N'------'),
(N'RES 0,(HL)', N'CB 86', 2, N'15', N'16', N'4', N'4', N'Bit', N'Reset bit 0 di (HL).', N'RES 0,(HL)', N'------'),
(N'IN A,(n)', N'DB n', 2, N'11', N'12', N'3', N'3', N'IO', N'A = porta n.', N'IN A,(FEh)', N'------'),
(N'IN A,(C)', N'ED 78', 2, N'12', N'13', N'3', N'3', N'IO', N'A = porta C.', N'IN A,(C)', N'SZHPPN*'),
(N'OUT (n),A', N'D3 n', 2, N'11', N'12', N'3', N'3', N'IO', N'Porta n = A.', N'OUT (FEh),A', N'------'),
(N'OUT (C),A', N'ED 79', 2, N'12', N'13', N'3', N'3', N'IO', N'Porta C = A.', N'OUT (C),A', N'------'),
(N'INI', N'ED A2', 2, N'16', N'17', N'4', N'4', N'Block', N'(HL)=IN(C), HL++, B--.', N'INI', N'SZHPPN*'),
(N'INIR', N'ED B2', 2, N'21/16', N'22/17', N'5/4', N'5/4', N'Block', N'INI finché B=0.', N'INIR', N'SZHPPN*'),
(N'OUTI', N'ED A3', 2, N'16', N'17', N'4', N'4', N'Block', N'OUT(C)=(HL), HL++, B--.', N'OUTI', N'SZHPPN*'),
(N'OTIR', N'ED B3', 2, N'21/16', N'22/17', N'5/4', N'5/4', N'Block', N'OUTI finché B=0.', N'OTIR', N'SZHPPN*');
GO
SELECT COUNT(*) AS TotaleIstruzioni FROM dbo.Instructions;
PRINT 'Database Z80ASMGuide creato/aggiornato. Rieseguire questo script = aggiornare i dati.';
GO

-- Arricchimento descrizioni/esempi (istruzioni principali)
UPDATE dbo.Instructions SET
 Description = N'Add with Carry: somma (HL) e il flag Carry ad A. Aggiorna tutti i flag. Usato per addizioni multi-byte.',
 UsageExamples = N'; LD HL,Num16
  LD A,(HL)      ; low byte
  ADD A,C
  LD (HL),A
  INC HL
  LD A,(HL)      ; high byte
  ADC A,B        ; con carry dalla low
  LD (HL),A

; oppure:
  ADC A,(HL)'
WHERE Instruction = N'ADC A,(HL)';

UPDATE dbo.Instructions SET
 Description = N'Add with Carry immediato: A = A + n + Carry. Ideale per costanti in catene di addizione.',
 UsageExamples = N'  XOR A
  LD B,10
Loop:
  ADC A,01h      ; A aumenta di 1 + eventuale carry
  DJNZ Loop'
WHERE Instruction = N'ADC A,n';

UPDATE dbo.Instructions SET
 Description = N'Somma 16 bit con carry: HL = HL + BC + Carry. Utile per addizioni a 32 bit o multi-word.',
 UsageExamples = N'  ; somma DE:BC a HL:XX
  ADD HL,BC
  EX DE,HL
  ADC HL,DE'
WHERE Instruction = N'ADC HL,BC';

UPDATE dbo.Instructions SET
 Description = N'Somma A con (HL) senza carry iniziale. Flag C indica overflow/unsigned carry.',
 UsageExamples = N'  LD HL,Table
  LD A,05h
  ADD A,(HL)     ; A = 5 + valore in Table'
WHERE Instruction = N'ADD A,(HL)';

UPDATE dbo.Instructions SET
 Description = N'Somma 16 bit HL = HL + BC. Non modifica S,Z; aggiorna H,C,N=0.',
 UsageExamples = N'  LD HL,4000h
  LD BC,0010h
  ADD HL,BC      ; HL = 4010h'
WHERE Instruction = N'ADD HL,BC';

UPDATE dbo.Instructions SET
 Description = N'AND logico tra A e (HL). C=0, N=0, H=1. Utile per maschere su memoria.',
 UsageExamples = N'  LD HL,Flags
  LD A,0F0h
  AND (HL)       ; tiene solo nibble alto di (HL) in A'
WHERE Instruction = N'AND (HL)';

UPDATE dbo.Instructions SET
 Description = N'AND con immediato. Classico per isolare bit (es. AND 01h, AND 80h).',
 UsageExamples = N'  LD A,(Status)
  AND 01h
  JR NZ,Bit0Set  ; bit 0 era 1'
WHERE Instruction = N'AND n';

UPDATE dbo.Instructions SET
 Description = N'Test del bit 7 di (HL) senza modificarlo. Z=1 se bit=0. Non altera il valore in memoria.',
 UsageExamples = N'  LD HL,Sprite
  BIT 7,(HL)
  JR NZ,Visible  ; MSB = 1'
WHERE Instruction = N'BIT 7,(HL)';

UPDATE dbo.Instructions SET
 Description = N'Chiama subroutine a indirizzo assoluto NN (push PC, poi JP NN).',
 UsageExamples = N'  CALL PrintChar
  CALL 1234h

PrintChar:
  ; ...
  RET'
WHERE Instruction = N'CALL NN';

UPDATE dbo.Instructions SET
 Description = N'Call condizionata se Zero. Se Z=0 non chiama (10 T invece di 17).',
 UsageExamples = N'  CP 00h
  CALL Z,HandleZero'
WHERE Instruction = N'CALL Z,NN';

UPDATE dbo.Instructions SET
 Description = N'Confronta A con (HL): esegue A-(HL) aggiornando i flag, A resta invariato.',
 UsageExamples = N'  LD HL,Key
  LD A,1Bh       ; ESC
  CP (HL)
  JR Z,IsEsc'
WHERE Instruction = N'CP (HL)';

UPDATE dbo.Instructions SET
 Description = N'Decrementa B e salta relativo se B!=0. Loop contatore classico Z80.',
 UsageExamples = N'  LD B,10
Loop:
  CALL DoWork
  DJNZ Loop      ; ripete 10 volte'
WHERE Instruction = N'DJNZ d';

UPDATE dbo.Instructions SET
 Description = N'Jump assoluto a NN. Sempre eseguito.',
 UsageExamples = N'  JP Main
  JP 0000h       ; reset soft'
WHERE Instruction = N'JP NN';

UPDATE dbo.Instructions SET
 Description = N'Jump all''indirizzo contenuto in HL (come RET ma da registro).',
 UsageExamples = N'  LD HL,JumpTable
  ; HL punta alla routine
  JP (HL)'
WHERE Instruction = N'JP (HL)';

UPDATE dbo.Instructions SET
 Description = N'Jump relativo incondizionato. d = offset signed -126..+129 circa.',
 UsageExamples = N'  JR Skip
  NOP
Skip:
  LD A,1'
WHERE Instruction = N'JR d';

UPDATE dbo.Instructions SET
 Description = N'Jump relativo se non zero. Molto usato in loop e test.',
 UsageExamples = N'  DEC B
  JR NZ,Loop'
WHERE Instruction = N'JR NZ,d';

UPDATE dbo.Instructions SET
 Description = N'Carica A da (HL). Istruzione di load base da memoria puntata da HL.',
 UsageExamples = N'  LD HL,Buffer
  LD A,(HL)
  INC HL
  LD B,(HL)'
WHERE Instruction = N'LD A,(HL)';

UPDATE dbo.Instructions SET
 Description = N'Carica registro A con valore immediato n.',
 UsageExamples = N'  LD A,00h
  LD A,''A''
  LD A,255'
WHERE Instruction = N'LD A,n';

UPDATE dbo.Instructions SET
 Description = N'Carica HL con immediato 16 bit NN (little-endian in memoria programma).',
 UsageExamples = N'  LD HL,4000h
  LD HL,Buffer'
WHERE Instruction = N'LD HL,NN';

UPDATE dbo.Instructions SET
 Description = N'Block transfer: copia (HL)->(DE), incrementa HL e DE, decrementa BC. Ripete finché BC=0. Interrompibile.',
 UsageExamples = N'  LD HL,Source
  LD DE,Dest
  LD BC,256
  LDIR           ; copia 256 byte'
WHERE Instruction = N'LDIR';

UPDATE dbo.Instructions SET
 Description = N'OR tra A e (HL). C=0. Utile per settare bit da memoria.',
 UsageExamples = N'  LD HL,Mask
  LD A,(Value)
  OR (HL)'
WHERE Instruction = N'OR (HL)';

UPDATE dbo.Instructions SET
 Description = N'XOR A con se stesso: azzera A e pone Z=1, C=0. Idioma Z80 classico più veloce di LD A,0.',
 UsageExamples = N'  XOR A          ; A=0
  LD (HL),A'
WHERE Instruction = N'XOR A';

UPDATE dbo.Instructions SET
 Description = N'Sottrae (HL) da A. A = A - (HL).',
 UsageExamples = N'  LD HL,Minuendo
  LD A,10
  SUB (HL)'
WHERE Instruction = N'SUB (HL)';

UPDATE dbo.Instructions SET
 Description = N'Push AF sullo stack (SP-=2, mem[SP]=AF).',
 UsageExamples = N'  PUSH AF
  PUSH BC
  ; lavoro
  POP BC
  POP AF'
WHERE Instruction = N'PUSH AF';

UPDATE dbo.Instructions SET
 Description = N'Return da subroutine (pop PC).',
 UsageExamples = N'MySub:
  LD A,1
  RET'
WHERE Instruction = N'RET';

UPDATE dbo.Instructions SET
 Description = N'Return se Zero. Se Z=0 non torna (5 T invece di 11).',
 UsageExamples = N'  CP E
  RET Z'
WHERE Instruction = N'RET Z';

UPDATE dbo.Instructions SET
 Description = N'Rotate Left Accumulator attraverso Carry. Bit 7 -> C, C precedente -> bit 0.',
 UsageExamples = N'  ; shift left 16 bit HL tramite A
  RL L
  RL H'
WHERE Instruction = N'RLA';

UPDATE dbo.Instructions SET
 Description = N'Set del bit 7 di A (OR 80h). Non altera gli altri bit.',
 UsageExamples = N'  SET 7,A        ; A = A | 80h
  LD (HL),A'
WHERE Instruction = N'SET 7,A';

UPDATE dbo.Instructions SET
 Description = N'Reset (clear) del bit 0 di A.',
 UsageExamples = N'  RES 0,A        ; A = A & FEh'
WHERE Instruction = N'RES 0,A';

UPDATE dbo.Instructions SET
 Description = N'Input da porta n in A. Su molti sistemi n e'' la porta hardware.',
 UsageExamples = N'  IN A,(FEh)     ; es. tastiera ZX Spectrum'
WHERE Instruction = N'IN A,(n)';

UPDATE dbo.Instructions SET
 Description = N'Output di A sulla porta n.',
 UsageExamples = N'  LD A,02h
  OUT (FEh),A    ; es. bordo ZX'
WHERE Instruction = N'OUT (n),A';

UPDATE dbo.Instructions SET
 Description = N'No Operation: non fa nulla, consuma 4 T (5 con M1). Padding/timing.',
 UsageExamples = N'  NOP
  NOP
  NOP'
WHERE Instruction = N'NOP';

UPDATE dbo.Instructions SET
 Description = N'Halt: ferma la CPU fino a interrupt o reset. Usato per sync con VBlank/interrupt.',
 UsageExamples = N'  EI
  HALT           ; attende interrupt'
WHERE Instruction = N'HALT';

UPDATE dbo.Instructions SET
 Description = N'Disable Interrupts: IFF1=IFF2=0. Gli interrupt mascherabili non interrompono.',
 UsageExamples = N'  DI
  ; sezione critica
  EI'
WHERE Instruction = N'DI';

UPDATE dbo.Instructions SET
 Description = N'Enable Interrupts dopo l''istruzione successiva (ritardo di 1 istruzione).',
 UsageExamples = N'  EI
  RET            ; EI effettivo dopo RET'
WHERE Instruction = N'EI';

PRINT 'Enrich Descriptions completato';
SELECT TOP 5 Instruction, LEFT(Description,40) AS Descrizione, LEFT(UsageExamples,40) AS Esempio
FROM dbo.Instructions
WHERE Description LIKE N'%Add with Carry%' OR Instruction IN (N'LDIR',N'XOR A',N'DJNZ d');
GO


-- Verifica
SELECT COUNT(*) AS TotaleIstruzioni FROM dbo.Instructions;
SELECT TOP 10 Id, Instruction, Opcode, Category FROM dbo.Instructions ORDER BY Instruction;
GO

PRINT 'RefreshInstructions completato.';
GO
