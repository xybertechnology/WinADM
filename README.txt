=== WinADM: Windows Active Directory Management ===

Overview:
WinADM is a Windows Active Directory management tool. More features are being planned for a comprehensive Windows Active Directory management experience.

Current Features:
- Removing Domain Joined computers in batches.
- Pasting valid hostnames directly to the console (Option 2).
- Reading valid hostnames from a .txt (ONLY) file (Option 1).
- Audit logs for security and non-repudiation.

Key Details:
- RUN AS ADMINISTRATOR (with rights to delete objects).
- If using Option 1 to read directly from .txt files, ensure the format is as shown below for proper parsing:

HOSTNAME1
HOSTNAME2
HOSTNAME3
HOSTNAME4
HOSTNAME5
HOSTNAME6

(SPACES ARE ACCEPTABLE, HOWEVER TRIM WHITESPACE FOR BEST RESULTS)

- When pasting directly to console (Option 2), ensure that the format has no newline characters as shown below:

T1 T2 T3

Current Roadmap:
- Moving computers to other Organizational Units (OUs) in batches.
- Unlocking user objects (Given that the user has rights to do so on the DC).
- Adding computers to custom OUs (Given that the user has rights to do so on the DC).
- More in planning.