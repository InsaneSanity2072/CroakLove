components {
  id: "npc"
  component: "/core/npc/npc_script.script"
  properties {
    id: "npc_id"
    value: "npc2"
    type: PROPERTY_TYPE_HASH
  }
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"\\320\\241\\320\\275\\320\\270\\320\\274\\320\\276\\320\\272 \\321\\215\\320\\272\\321\\200\\320\\260\\320\\275\\320\\260 2026-12-06 004029\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/art/chibis/npc.atlas\"\n"
  "}\n"
  ""
  scale {
    x: 0.1
    y: 0.1
  }
}
embedded_components {
  id: "collisionobject"
  type: "collisionobject"
  data: "type: COLLISION_OBJECT_TYPE_TRIGGER\n"
  "mass: 0.0\n"
  "friction: 0.1\n"
  "restitution: 0.5\n"
  "group: \"interact_zone\"\n"
  "mask: \"player\"\n"
  "embedded_collision_shape {\n"
  "  shapes {\n"
  "    shape_type: TYPE_BOX\n"
  "    position {\n"
  "    }\n"
  "    rotation {\n"
  "    }\n"
  "    index: 0\n"
  "    count: 3\n"
  "  }\n"
  "  data: 48.0\n"
  "  data: 48.0\n"
  "  data: 10.0\n"
  "}\n"
  ""
}
