require "prototypes/internals"

local api = require "__pk-helicotorio__/api"

local function shaft_ani(horizontal, still)
  -- on horizontal, "spinning down" is clockwise
  local path = "__pk-helicotorio__/graphics/shafts/shaft-"
    .. (horizontal and "horizontal" or "vertical")
  return util.sprite_load(path, {
    frame_count = still and 8 or 1,
    repeat_count = still and 1 or 8,
    scale = 0.5,
  })
end
local shaft_sdo = {
  north = -1,
}

local function shaft_covers()
  local out = {}
  for _,dirstr in ipairs{"north", "south", "east", "west"} do
    local shift = {0, 0}
    if dirstr == "north" then
      shift = {-0.375, math.sqrt(2)/4}
    elseif dirstr == "south" then
      shift = {0.375, -math.sqrt(2)/4}
    end
    local sprite = {
      filename = "__pk-helicotorio__/graphics/shafts/brace-" .. dirstr .. ".png",
      width = 64,
      height = 64,
      scale = 0.5,
      shift = shift
    }
    out[dirstr] = sprite
  end

  return out
end

local function script_effect(name)
  return {
    type = "direct",
    action_delivery = {
      type = "instant",
      source_effects = {
        type = "script",
        effect_id = name
      }
    }
  }
end

data:extend{
  {
    type = "assembling-machine",
    name = "pk-shaft",
    icon = "__base__/graphics/icons/arrows/signal-left-right-arrow.png",
    flags = {"placeable-player", "player-creation"},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    -- it is established that you can't walk through pipes i guess
    collision_box = {{-0.49, -0.49}, {0.49, 0.49}},
    crafting_categories = {"pk-shafts"},
    fixed_recipe = "pk-make-rotation",
    source_inventory_size = 0,
    result_inventory_size = 0,
    show_recipe_icon = false,
    show_recipe_icon_on_map = false,

    energy_usage = "1kW",
    energy_source = {
      type = "fluid",
      burns_fluid = true,
      scale_fluid_usage = true,
      effectivity = 0.9,
      render_no_power_icon = false,
      fluid_box = {
        volume = 1,
        always_draw_covers = false,
        filter = "pk-rotation",
        production_type = "input",
        pipe_covers = shaft_covers(),
        secondary_draw_orders = shaft_sdo,
        pipe_connections = {{
          connection_category = "pk-rotation",
          position = {0, 0},
          direction = defines.direction.north,
          flow_direction = "input",
        }},
      }
    },
    crafting_speed = 1,
    fluid_boxes = {{
      volume = 1,
      -- hide_connection_info = true,
      production_type = "output",
      pipe_covers = shaft_covers(),
      secondary_draw_orders = shaft_sdo,
      pipe_connections = {{
        connection_category = "pk-rotation",
        position = {0, 0},
        direction = defines.direction.south,
        flow_direction = "output",
      }},
    }},

    graphics_set = {
      animation = {
        north = shaft_ani(false, true),
        south = shaft_ani(false, true),
        west = shaft_ani(true, true),
        east = shaft_ani(true, true),
      },
      working_visualisations = {
        {
          north_animation = shaft_ani(false, false),
          south_animation = shaft_ani(false, false),
          west_animation = shaft_ani(true, false),
          east_animation = shaft_ani(true, false),
        },
      }
    }
  },
}
