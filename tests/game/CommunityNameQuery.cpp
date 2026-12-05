#include "tc_catch2.h"
#include "QueryPackets.h"

TEST_CASE("Community name replies echo the full lookup key, including on a miss", "[CommunityNameQuery]")
{
    using namespace WorldPackets::Query;
    ObjectGuid const account = ObjectGuid::Create<HighGuid::BNetAccount>(231);
    uint64 const member = (uint64(95) << 48) | 0x123456789ULL;
    WorldPacket request(CMSG_QUERY_PLAYER_NAME_BY_COMMUNITY_ID);
    request << account << member;
    QueryPlayerNameByCommunityId query(std::move(request));
    query.Read();
    REQUIRE(query.BnetAccount == account);
    REQUIRE(query.MemberId == member);
    REQUIRE(query.GetRawPacket()->rpos() == query.GetRawPacket()->size());

    QueryPlayerNameByCommunityIdResponse response;
    response.BnetAccount = query.BnetAccount;
    response.MemberId = query.MemberId;
    WorldPacket expected(SMSG_QUERY_PLAYER_NAME_BY_COMMUNITY_ID_RESPONSE);
    SECTION("Unknown member has no character payload")
    {
        expected << uint8(1) << account << member;
    }
    SECTION("Known member has a Forever character name record")
    {
        PlayerGuidLookupData& data = response.Data.emplace();
        data.Name = "Guildmate";
        data.Surname = "Surname";
        data.GuildClubMemberID = member;
        expected << uint8(0) << account << member << data;
    }
    WorldPacket const* packet = response.Write();
    CHECK(packet->GetOpcode() == expected.GetOpcode());
    REQUIRE(packet->size() == expected.size());
    CHECK(std::equal(expected.data(), expected.data() + expected.size(), packet->data()));
}
