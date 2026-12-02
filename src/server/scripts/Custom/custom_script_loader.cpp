/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// This is where scripts' loading functions should be declared:
void AddClassicScripts();
void AddStarterGuildScripts();
void AddSC_horadric_cube();
void AddSC_rune_system();
void AddSC_reroll_addon();
void AddSC_creature_random_buff();
void AddSC_player_modes();
void AddSC_congrats_on_level();
void AddSC_portable_services();
void AddSC_stock_market();
void AddSC_hearthstone_menu();
void AddSC_profession_master();

// The name of this function should match:
// void Add${NameOfDirectory}Scripts()
void AddCustomScripts()
{
    AddClassicScripts();
    AddStarterGuildScripts();
    AddSC_player_modes();
    AddSC_horadric_cube();
    AddSC_rune_system();
    AddSC_reroll_addon();
    AddSC_creature_random_buff();
    AddSC_congrats_on_level();
    AddSC_portable_services();
    AddSC_stock_market();
    AddSC_hearthstone_menu();
    AddSC_profession_master();
}
