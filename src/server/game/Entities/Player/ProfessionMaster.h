/*
 * Profession mastery auras configured from world.mod_professional_master.
 */

#ifndef TRINITYCORE_PROFESSIONMASTER_H
#define TRINITYCORE_PROFESSIONMASTER_H

#include "Define.h"

class Player;

namespace ProfessionMaster
{
    constexpr uint32 SpellIdBase = 932001;
    constexpr uint32 SecondaryMasterSpellId = 932013;
    constexpr uint32 PrimaryMasterSpellId = 932014;

    void Load();
    void Recompute(Player* player);
}

#endif
