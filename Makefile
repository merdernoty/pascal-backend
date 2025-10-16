APP_NAME = main
FPC = fpc
SRC = main.pas

FPC_FLAGS = -MObjFPC -Sh -O2 -g -gl -CX -XX -Xs

all: build

build:
	@echo "Компиляция проекта..."
	$(FPC) $(FPC_FLAGS) $(SRC)

run: build
	@echo "Запуск..."
	./$(APP_NAME)

clean:
	@echo "Очистка..."
	rm -f $(APP_NAME) *.o *.ppu
