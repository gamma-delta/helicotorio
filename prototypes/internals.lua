data:extend{
  {
    type = "fluid",
    name = "pk-rotation",
    fuel_value = "1J",
    default_temperature = 1,

    icon = "__base__/graphics/icons/arrows/signal-clockwise-circle-arrow.png",
    base_color = {0.8, 0.65, 0.2, 1.0},
    flow_color = {0.8, 0.65, 0.2, 1.0},
    auto_barrel = false,
  },
  {
    type = "recipe-category",
    name = "pk-shafts",
  },

  -- Generate 1kj per second
  {
    type = "recipe",
    name = "pk-make-rotation",
    icon = "__base__/graphics/icons/signal/signal-trash-bin.png",
    ingredients = {},
    results = {{type="fluid", name="pk-rotation", amount=10}},
    energy_required = 1/100,
    category = "pk-shafts",
    hidden = true,
  },
}
