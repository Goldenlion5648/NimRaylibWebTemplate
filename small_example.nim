

import raylib, raymath, std/math

const
    ScreenWidth = 800
    ScreenHeight = 450



proc main() =
    # Initialization
    initWindow(ScreenWidth, ScreenHeight, "This is a small example program")
    var spiralTexture = loadTexture("resources/spiral.png")
    var imageRectangle = Rectangle(x: 300, y: 100, width: spiralTexture.width.float32, height: spiralTexture.height.toFloat)
    defer: 
        closeWindow()
    var score = 0
    setTargetFPS(60) 

    # Main game loop
    while not windowShouldClose():    # Detect window close button or ESC key
        # Update
        if isKeyDown(KeyboardKey.Space):
            score += 1

        # Draw
        drawing():
            clearBackground(Red)
            drawTexture(spiralTexture, Vector2(x: 300, y: 100), White)
            drawText("hello there" & $score, int32(0), int32(0), int32(20), White)

main()
