#define F_CPU 1000000UL // Default internal RC Oscillator frequency (1 MHz)
#include <avr/io.h>
#include <util/delay.h>

// Disable JTAG so PORTC can be fully used as standard I/O
static void disable_jtag(void) {
    MCUCSR |= (1 << JTD);
    MCUCSR |= (1 << JTD);
}

// Custom 8x8 character pattern (e.g., Letter 'A')
// 1 = LED ON, 0 = LED OFF
static const uint8_t pattern[8] = {
    0b00111100,
    0b01000010, 
    0b01000010, 
    0b01000010,
    0b01001010, 
    0b01000100, 
    0b00111010, 
    0b00000001 
};

// Function to scan and render the matrix for a brief moment (Persistence of Vision)
// color: 'R' = Red, 'G' = Green
static void display_frame(const uint8_t frame[], char color, uint16_t duration_ms) {
    uint16_t cycles = duration_ms / 16; // ~16ms total per full 8-row scan cycle
    if (cycles == 0) cycles = 1;         // Safeguard to ensure at least one scan occurs
    
    for (uint16_t c = 0; c < cycles; c++) {
        for (uint8_t row = 0; row < 8; row++) {
            // 1. Turn on active row (Active HIGH)
            PORTA = (1 << row);
            
            // 2. Active LOW for columns (Invert bits because 0 lights up cathode)
            if (color == 'R' || color == 'r') {
                PORTB = ~frame[row]; // Red ON
                PORTC = 0xFF;        // Green OFF
            } else if (color == 'G' || color == 'g') {
                PORTB = 0xFF;        // Red OFF
                PORTC = ~frame[row]; // Green ON
            }

            // Persistence of vision delay per row (~2ms)
            _delay_ms(2);

            // Turn off all rows/cols to prevent ghosting
            PORTA = 0x00;
            PORTB = 0xFF;
            PORTC = 0xFF;
        }
    }
}

// Left bit-rotation helper function
static uint8_t rotate_left(uint8_t val, uint8_t shift) {
    shift &= 7; // Clamp shift count between 0-7
    if (shift == 0) return val;
    return (uint8_t)((val << shift) | (val >> (8 - shift)));
}

// Right bit-rotation helper function
static uint8_t rotate_right(uint8_t val, uint8_t shift) {
    shift &= 7; // Clamp shift count between 0-7
    if (shift == 0) return val;
    return (uint8_t)((val >> shift) | (val << (8 - shift)));
}

int main(void) {
    disable_jtag(); // Disable JTAG interface on PORTC

    // Set PORTA, PORTB, PORTC as outputs
    DDRA = 0xFF;
    DDRB = 0xFF;
    DDRC = 0xFF;

    // Initial state: Rows LOW, Cols HIGH (All OFF)
    PORTA = 0x00;
    PORTB = 0xFF;
    PORTC = 0xFF;

    // =========================================================================
    // LAB CONTROLS (Modify these variables as assigned by your teacher):
    // =========================================================================
    uint8_t mode = 1;              // 1 = Static, 2 = Flash, 3 = Rotation
    char selected_color = 'R';     // 'R' for Red, 'G' for Green
    char rotation_direction = 'R';  // 'L' for Left, 'R' for Right
    // =========================================================================

    while (1) {
        if (mode == 1) {
            // PART 1: Static Display
            display_frame(pattern, selected_color, 100);
            
        } else if (mode == 2) {
            // PART 2: Flashing Display
            display_frame(pattern, selected_color, 500); // ON for 500ms
            
            // OFF for 500ms
            PORTA = 0x00;
            PORTB = 0xFF;
            PORTC = 0xFF;
            _delay_ms(500);
            
        } else if (mode == 3) {
            // PART 3: Rotating Display (Left or Right)
            uint8_t rotated_pattern[8];
            
            for (uint8_t shift = 0; shift < 8; shift++) {
                for (uint8_t i = 0; i < 8; i++) {
                    if (rotation_direction == 'L' || rotation_direction == 'l') {
                        rotated_pattern[i] = rotate_left(pattern[i], shift);
                    } else {
                        rotated_pattern[i] = rotate_right(pattern[i], shift);
                    }
                }
                // Display each frame of rotation for 200ms
                display_frame(rotated_pattern, selected_color, 200);
            }
        }
    }

    return 0;
}