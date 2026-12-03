#include "ProfessionMaster.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"

#include <array>
#include <span>
#include <unordered_map>

namespace
{
    enum ProfessionGroup : uint8
    {
        PROFESSION_GROUP_SECONDARY = 1,
        PROFESSION_GROUP_PRIMARY = 2
    };

    struct Definition
    {
        uint32 SkillId = 0;
        uint16 RequiredRank = 300;
        uint32 SpellId = 0;
        uint8 Group = 0;
        float StaminaPct = 0;
        float HealthRegenPerFiveSeconds = 0;
        float ManaRegenPerFiveSeconds = 0;
        float DamagePct = 0;
        float DamageTakenReductionPct = 0;
    };

    std::unordered_map<uint32, Definition> _definitions;
    std::array<uint32, 3> const SecondarySkills = { SKILL_COOKING, SKILL_FISHING, 129 };
    std::array<uint32, 9> const PrimarySkills =
    {
        SKILL_ENCHANTING, SKILL_ENGINEERING, SKILL_HERBALISM,
        SKILL_LEATHERWORKING, SKILL_TAILORING, SKILL_MINING,
        SKILL_SKINNING, SKILL_ALCHEMY, SKILL_BLACKSMITHING
    };

    bool IsEnabled()
    {
        return sConfigMgr->GetBoolDefault("ProfessionMaster.Enable", true, true);
    }

    void RemoveProfessionMasterAuras(Player* player)
    {
        for (uint32 spellId = ProfessionMaster::SpellIdBase; spellId <= ProfessionMaster::PrimaryMasterSpellId; ++spellId)
            player->RemoveAurasDueToSpell(spellId);
    }

    Definition const* FindBySkill(uint32 skillId)
    {
        for (auto const& [entry, definition] : _definitions)
            if (definition.SkillId == skillId)
                return &definition;
        return nullptr;
    }

    Definition const* FindBySpell(uint32 spellId)
    {
        for (auto const& [entry, definition] : _definitions)
            if (definition.SpellId == spellId)
                return &definition;
        return nullptr;
    }

    bool HasMastered(Player* player, Definition const& definition)
    {
        return definition.SkillId && player->HasSkill(definition.SkillId)
            && player->GetPureSkillValue(definition.SkillId) >= definition.RequiredRank;
    }

    bool HasMasteredAll(Player* player, std::span<uint32 const> skills)
    {
        for (uint32 skillId : skills)
        {
            Definition const* definition = FindBySkill(skillId);
            if (!definition || !HasMastered(player, *definition))
                return false;
        }
        return true;
    }

    void Apply(Player* player, Definition const& definition)
    {
        if (Aura* aura = player->AddAura(definition.SpellId, player))
        {
            aura->SetMaxDuration(-1);
            aura->SetDuration(-1);
            if (definition.Group == PROFESSION_GROUP_SECONDARY)
            {
                if (AuraEffect* stamina = aura->GetEffect(EFFECT_0))
                    stamina->ChangeAmount(definition.StaminaPct, true);
                if (AuraEffect* health = aura->GetEffect(EFFECT_1))
                    health->ChangeAmount(definition.HealthRegenPerFiveSeconds * 2.0f / 5.0f, true);
                if (AuraEffect* mana = aura->GetEffect(EFFECT_2))
                    mana->ChangeAmount(definition.ManaRegenPerFiveSeconds, true);
            }
            else
            {
                if (AuraEffect* damage = aura->GetEffect(EFFECT_0))
                    damage->ChangeAmount(definition.DamagePct, true);
                if (AuraEffect* taken = aura->GetEffect(EFFECT_1))
                    taken->ChangeAmount(-definition.DamageTakenReductionPct, true);
            }
        }
    }
}

namespace ProfessionMaster
{
    void Load()
    {
        _definitions.clear();
        if (!IsEnabled())
        {
            TC_LOG_INFO("server.loading", "Profession master system is disabled");
            return;
        }

        if (QueryResult result = WorldDatabase.Query(
            "SELECT entry, skill_id, required_rank, spell_id, profession_group, "
            "stamina_pct, health_regen_per_5_seconds, mana_regen_per_5_seconds, "
            "damage_pct, damage_taken_reduction_pct "
            "FROM mod_professional_master WHERE enabled=1 ORDER BY entry"))
        {
            do
            {
                Field* fields = result->Fetch();
                Definition definition;
                definition.SkillId = fields[1].GetUInt32();
                definition.RequiredRank = uint16(fields[2].GetUInt32());
                definition.SpellId = fields[3].GetUInt32();
                definition.Group = fields[4].GetUInt8();
                definition.StaminaPct = fields[5].GetFloat();
                definition.HealthRegenPerFiveSeconds = fields[6].GetFloat();
                definition.ManaRegenPerFiveSeconds = fields[7].GetFloat();
                definition.DamagePct = fields[8].GetFloat();
                definition.DamageTakenReductionPct = fields[9].GetFloat();
                _definitions[fields[0].GetUInt32()] = definition;
            } while (result->NextRow());
        }

        TC_LOG_INFO("server.loading", ">> Loaded {} profession master aura definitions", uint32(_definitions.size()));
    }

    void Recompute(Player* player)
    {
        if (!player)
            return;

        RemoveProfessionMasterAuras(player);
        if (!IsEnabled() || _definitions.empty())
            return;

        if (HasMasteredAll(player, SecondarySkills))
        {
            if (Definition const* master = FindBySpell(SecondaryMasterSpellId))
                Apply(player, *master);
        }
        else
        {
            for (uint32 skillId : SecondarySkills)
                if (Definition const* definition = FindBySkill(skillId))
                    if (HasMastered(player, *definition))
                        Apply(player, *definition);
        }

        if (HasMasteredAll(player, PrimarySkills))
        {
            if (Definition const* master = FindBySpell(PrimaryMasterSpellId))
                Apply(player, *master);
        }
        else
        {
            for (uint32 skillId : PrimarySkills)
                if (Definition const* definition = FindBySkill(skillId))
                    if (HasMastered(player, *definition))
                        Apply(player, *definition);
        }
    }
}

class profession_master_worldscript : public WorldScript
{
public:
    profession_master_worldscript() : WorldScript("profession_master_worldscript") { }

    void OnWorldInitialized() override
    {
        ProfessionMaster::Load();
    }
};

class profession_master_playerscript : public PlayerScript
{
public:
    profession_master_playerscript() : PlayerScript("profession_master_playerscript") { }

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        ProfessionMaster::Recompute(player);
    }

    void OnSkillChanged(Player* player, uint32 /*skillId*/, uint16 /*oldValue*/, uint16 /*newValue*/) override
    {
        ProfessionMaster::Recompute(player);
    }
};

void AddSC_profession_master()
{
    new profession_master_worldscript();
    new profession_master_playerscript();
}
