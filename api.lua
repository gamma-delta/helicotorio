local api = {}

function api.rotation_energy_source(energy_cfg, fluidbox_cfg)
  local fluidbox = util.merge{
    {
      volume = 1,
      filter = "pk-rotation-fluid",
      hide_connection_info = true,
      max_pipeline_extent = 32,
    },
    fluidbox_cfg
  }
  return util.merge{
    {
      type = "fluid",
      burns_fluid = false,
      effectivity = 1,
      scale_fluid_usage = true,
      render_no_power_icon = false,
      fluid_box = fluidbox
    },
    energy_cfg
  }
end

function api.make_shaft(passive_drain, exit_dirs, cfg)
  local pipe_conns = {}
  for _,dir in ipairs(exit_dirs) do
    local realdir = dir
    if type(dir) ~= "number" then
      realdir = defines.direction[dir]
    end
    table.insert(pipe_conns, {
      connection_category = "pk-rotation",
      direction = realdir,
      position = {0, 0}
    })
  end
  
  local it = {
    type = "assembling-machine",
    flags = {"placeable-player", "player-creation"},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    -- it is established that you can't walk through pipes i guess
    collision_box = {{-0.49, -0.49}, {0.49, 0.49}},
    crafting_categories = {"pk-rotation-internal"},
    crafting_speed = 1,
    fixed_recipe = "pk-waste-time",
    show_recipe_icon = false,
    show_recipe_icon_on_map = false,

    passive_drain = passive_drain,
    energy_source = api.rotation_energy_source({}, {
      pipe_connections = pipe_conns
    })
  }

  return util.merge{it, cfg}
end

return api
