SDL2DIR ?= ../SDL
SDL2_INCLUDE ?= $(SDL2DIR)/include
SDL2_LIB ?= $(SDL2DIR)

CFLAGS += -I. -I$(SDL2_INCLUDE)

OBJS = SDL2_framerate.o SDL2_gfxPrimitives.o SDL2_imageFilter.o SDL2_rotozoom.o
TARGET = libSDL2_gfx.a
TESTS = test/testgfx test/testframerate test/testrotozoom test/testimagefilter

.PHONY: all tests clean

all: $(TARGET)

tests: $(TESTS)

$(TARGET): $(OBJS)
	rm -f $@
	$(AR) rcs $@ $(OBJS)

%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<

$(TESTS): %: %.c $(TARGET)
	$(CC) $(CFLAGS) -o $@ $< $(TARGET) $(SDL2_LIB)/libSDL2_test.a $(SDL2_LIB)/libSDL2.a $(LIBS)

clean:
	rm -f $(OBJS) $(TARGET) $(TESTS)
