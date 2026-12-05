#include "tc_catch2.h"
#include "InstancePackets.h"
#include "TalentPackets.h"

TEST_CASE("Encounter release and involuntary talent reset send their single flag byte", "[ReleaseAndResetPackets]")
{
    WorldPackets::Instance::InstanceEncounterAllowReleaseInProgress release;
    WorldPacket const* packet = release.Write();
    REQUIRE(packet->size() == 1);
    CHECK((*packet)[0] == 0x80);

    for (bool pet : { false, true })
    {
        WorldPackets::Talent::TalentsInvoluntarilyReset reset(pet);
        packet = reset.Write();
        REQUIRE(packet->size() == 1);
        CHECK((*packet)[0] == (pet ? 0x80 : 0x00));
    }
}
