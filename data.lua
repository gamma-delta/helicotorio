local api = require "__pk-helicotorio__/api"

-- Represent SU as volume, and speed as temperature
--
-- What are the (physical) units of SU?
-- 1SU * 1RPM = 1kJ
-- ?? * speed = Force*Distance
-- ?? * (distance/time) = force*distance
-- ?? / time = force
-- ?? / time = mass * acceleration
-- ?? / time = mass * (distance/time^2)
-- ?? = mass * distance/time
-- ?? = mass * speed = MOMENTUM
-- unfortunately there is not a good short name for a unit of
-- momentum (it's the "newton-second") so I suppose "SU" is fine.

function rotation_ani(horizontal, still)
  local path = "__pk-helicotorio__/graphics/shaft-"
    .. (horizontal and "horizontal" or "vertical")
  return util.sprite_load(path, {
    frame_count = still and 8 or 1,
    repeat_count = still and 1 or 8,
    scale = 0.5,
  })
end

data:extend{
  {
    type = "fluid",
    name = "pk-rotation-fluid",
    default_temperature = 0,
    max_temperature = 2048,
    heat_capacity = "1kJ",
    -- Gas animation is a lot more flexible than the fluid animation
    gas_temperature = -1,

    icon = "__base__/graphics/icons/arrows/signal-clockwise-circle-arrow.png",
    base_color = {0.8, 0.75, 0.2, 1.0},
    flow_color = {0.8, 0.75, 0.2, 1.0},
    auto_barrel = false,
  },
  {
    type = "recipe-category",
    name = "pk-rotation-internal",
  },
  {
    type = "recipe",
    name = "pk-waste-time",
    icon = "__base__/graphics/icons/signal/signal-trash-bin.png",
    ingredients = {},
    results = {},
    category = "pk-rotation-internal",
    hidden = true,
  },

  api.make_shaft("1kW", {"north", "south"}, {
    name = "pk-shaft-1",
    icon = "__base__/graphics/icons/arrows/signal-left-right-arrow.png",
    graphics_set = {
      animation = {
        north = rotation_ani(false, false),
        south = rotation_ani(false, false),
        west = rotation_ani(true, false),
        east = rotation_ani(true, false),
      },
      idle_animation = {
        north = rotation_ani(false, true),
        south = rotation_ani(false, true),
        west = rotation_ani(true, true),
        east = rotation_ani(true, true),
      },
    }
  })
}
