import os
from PIL import Image, ImageDraw, ImageFont


def char_to_8x8_bitmap(char):
    # Create an 8x8 monochrome (1-bit) image
    img = Image.new("1", (8, 8), color=0)
    draw = ImageDraw.Draw(img)

    # Try loading a standard monospaced font; fallback to default if unavailable
    try:
        # Load a small system font (works well on Windows/Linux)
        font = ImageFont.truetype("arial.ttf", 8)
    except IOError:
        font = ImageFont.load_default()

    # Get bounding box to center the character in the 8x8 frame
    bbox = draw.textbbox((0, 0), char, font=font)
    text_width = bbox[2] - bbox[0]
    text_height = bbox[3] - bbox[1]

    # Calculate centered position
    x = (8 - text_width) // 2
    y = (8 - text_height) // 2 - bbox[1]

    # Draw character (white pixel = 1)
    draw.text((x, y), char, fill=1, font=font)

    # Convert 8x8 pixels into 8 bytes of binary strings
    pattern_bytes = []
    for row in range(8):
        byte_val = 0
        for col in range(8):
            pixel = img.getpixel((col, row))
            if pixel > 0:
                byte_val |= 1 << (7 - col)  # MSB on the left
        pattern_bytes.append(f"    0b{byte_val:08b}")

    return pattern_bytes


def main():
    user_input = input("Enter a character to generate matrix pattern: ").strip()

    if not user_input:
        print("Error: No character entered.")
        return

    char = user_input[0]  # Take the first character if user typed a string

    bitmap = char_to_8x8_bitmap(char)

    # Format output as Atmel Studio C code
    c_code = "static const uint8_t pattern[8] = {\n"
    c_code += ",\n".join(bitmap)
    c_code += "\n};\n"

    # Save to output.txt
    output_filename = "output.txt"
    with open(output_filename, "w") as f:
        f.write(c_code)

    print(f"\nSuccessfully generated pattern for '{char}' into {output_filename}:\n")
    print(c_code)


if __name__ == "__main__":
    main()