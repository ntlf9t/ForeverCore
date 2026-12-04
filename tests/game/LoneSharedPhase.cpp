/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 */

#include "tc_catch2.h"

#include "PhaseShift.h"
#include "PhasingHandler.h"
#include "PlayerMode.h"

TEST_CASE("Lone world phase is shared and isolated from the unphased world", "[LoneSharedPhase]")
{
    PhaseShift first;
    PhaseShift second;
    PhaseShift normal;
    PhasingHandler::InitDbPhaseShift(first, 0, PlayerMode::LonePhaseId, 0);
    PhasingHandler::InitDbPhaseShift(second, 0, PlayerMode::LonePhaseId, 0);
    PhasingHandler::InitDbPhaseShift(normal, 0, 0, 0);

    REQUIRE_FALSE(PhasingHandler::IsPersonalPhase(PlayerMode::LonePhaseId));
    REQUIRE_FALSE(first.HasPersonalPhase());
    REQUIRE(first.CanSee(second));
    REQUIRE(second.CanSee(first));
    REQUIRE_FALSE(first.CanSee(normal));
    REQUIRE_FALSE(normal.CanSee(first));
}
