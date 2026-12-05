#include "tc_catch2.h"
#include "GuildPackets.h"

TEST_CASE("Guild recipe masks union spells by skill and bound the final bit", "[GuildRecipes]")
{
    WorldPackets::Guild::GuildKnownRecipes response;
    response.AddRecipe(164, 1);
    response.AddRecipe(164, 7);
    response.AddRecipe(164, 1);
    response.AddRecipe(197, 4799);
    response.AddRecipe(333, 4800);
    response.AddRecipe(333, -1);
    WorldPacket const* data = response.Write();
    REQUIRE(data->size() == 4 + 2 * (4 + 600));
    CHECK(data->read<uint32>(0) == 2);
    CHECK(data->read<uint32>(4) == 164);
    CHECK(data->read<uint8>(8) == 0x82);
    CHECK(data->read<uint32>(608) == 197);
    CHECK(data->read<uint8>(data->size() - 1) == 0x80);
}
