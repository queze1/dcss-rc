-- Exclude all enemies in LOS if at least one is not excluded
-- If all enemies in LOS are excluded, remove all exclusions on enemies
function ToggleEnemyExclusions()
    local enemies = {}
    local has_unexcluded_enemy = false

    for _, c in ipairs(los_coords()) do
        local mons = monster.get_monster_at(c.x, c.y)
        if mons and is_enemy(mons) then
            table.insert(enemies, c)
            if not travel.is_excluded(c.x, c.y) then
                has_unexcluded_enemy = true
            end
        end
    end

    for _, c in ipairs(enemies) do
        if has_unexcluded_enemy then
            travel.set_exclude(c.x, c.y)
        else
            travel.del_exclude(c.x, c.y)
        end
    end
end
