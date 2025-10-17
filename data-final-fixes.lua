for _,pipe in pairs(data.raw["infinity-pipe"]) do
  for _,conn in ipairs(pipe.fluid_box.pipe_connections) do
    if type(conn.connection_category) == "table" then
      table.insert(conn.connection_category, "pk-rotation")
    elseif type(conn.connection_category) == "string" then
      local it = conn.connection_category
      conn.connection_category = {it, "pk-rotation"}
    else
      conn.connection_category = {"default", "pk-rotation"}
    end
  end
end
