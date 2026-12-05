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

#include "tc_catch2.h"

#include "ProtobufJSON.h"
#include "RealmList.pb.h"

TEST_CASE("Protobuf JSON ignores unknown client fields", "[ProtobufJSON]")
{
    JSON::RealmList::RealmListTicketClientInformation clientInfo;
    std::string_view json = R"(
        {
          "info": {
            "secret": [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31],
            "systemPlatformType": 19,
            "futureNested": {"items": [1, {"enabled": true}]}
          }
        }
    )";

    REQUIRE(JSON::Deserialize(json, &clientInfo));
    REQUIRE(clientInfo.info().secret().size() == 32);
    REQUIRE(uint8(clientInfo.info().secret()[0]) == 0);
    REQUIRE(uint8(clientInfo.info().secret()[31]) == 31);
}

TEST_CASE("Protobuf JSON rejects invalid known fields", "[ProtobufJSON]")
{
    JSON::RealmList::RealmListTicketClientInformation clientInfo;

    REQUIRE_FALSE(JSON::Deserialize(R"({"info":{"secret":"not-byte-array"}})", &clientInfo));
}
