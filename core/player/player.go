components {
  id: "char_main"
  component: "/core/player/char_main.script"
}
components {
  id: "KinematicCollision"
  component: "/core/player/KinematicCollision.script"
}
components {
  id: "dialog"
  component: "/core/gui/dialog.gui"
}
components {
  id: "dialogscript"
  component: "/core/player/dialogscript.script"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"rainFrogFront\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/art/sprites/player/rainFrog/rainFrogPlayer.atlas\"\n"
  "}\n"
  ""
}
embedded_components {
  id: "collisionobject"
  type: "collisionobject"
  data: "type: COLLISION_OBJECT_TYPE_KINEMATIC\n"
  "mass: 0.0\n"
  "friction: 0.1\n"
  "restitution: 0.5\n"
  "group: \"player\"\n"
  "mask: \"trap\"\n"
  "mask: \"obstacle\"\n"
  "mask: \"trigger\"\n"
  "mask: \"interact_zone\"\n"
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
  "  data: 64.0\n"
  "  data: 64.0\n"
  "  data: 10.0\n"
  "}\n"
  ""
}
