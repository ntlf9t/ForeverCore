#include "tc_catch2.h"
#include "BattlenetRpcErrorCodes.h"
#include "ClientBuildInfo.h"
#include "FriendsService.h"
#include "SharedDefines.h"

TEST_CASE("WoW.GameData RPC rejects unsolicited or misaddressed messages", "[GameDataNotification]")
{
    WorldSession session(10, "BOTTEST", 20, "", {}, SEC_PLAYER, uint8(EXPANSION_LEVEL_CURRENT),
        0, "", Minutes(0), 0, ClientBuild::VariantId{}, LOCALE_enUS, 0, false, true);
    Battlenet::Services::GameDataNotificationService service(&session);
    notification::v2::client::SendNotificationRequest request;
    auto* options = request.mutable_options();
    options->set_type("WoW.GameData");
    options->set_target_account_id(21);
    options->mutable_filter()->set_title_id(0x576F57);
    auto* attr = options->add_attribute();
    attr->set_name("GameDataPayload");
    attr->mutable_value()->set_string_value("ExampleAddon\tping");
    for (auto name : { "SenderGameAccount", "TargetGameAccount" })
    {
        account::v2::GameAccountHandle handle;
        handle.set_title_id(0x576F57);
        handle.set_id(options->attribute_size() == 1 ? 10 : 11);
        auto* field = options->add_attribute();
        field->set_name(name);
        field->mutable_value()->set_blob_value(handle.SerializeAsString());
    }

    std::function<void(ServiceBase*, uint32, google::protobuf::Message const*)> continuation;
    auto send = [&] { return service.HandleSendNotification(&request, nullptr, continuation); };
    SECTION("well-formed request without a friend relationship")
    {
        CHECK(send() == ERROR_INVALID_TARGET_ID);
    }
    SECTION("64-bit target must not alias a local account")
    {
        options->set_target_account_id((uint64(1) << 32) + 21);
        CHECK(send() == ERROR_INVALID_ARGS);
    }
    SECTION("malformed game handle")
    {
        options->mutable_attribute(1)->mutable_value()->set_blob_value("\x80");
        CHECK(send() == ERROR_INVALID_ARGS);
    }
    SECTION("unsupported notification type")
    {
        options->set_type("Other");
        CHECK(send() == ERROR_NOTIFICATION_INVALID_NOTIFICATION_TYPE);
    }
}
