.PHONY: setup generate clean test

# Configuración inicial tras clonar el repositorio
setup:
	@echo "🚀 Instalando dependencias SPM..."
	tuist install

# Generar la estructura limpia de Xcode
generate:
	@echo "🏗️ Generando workspace..."
	tuist generate

# Limpiar cachés de Tuist y artefactos generados
clean:
	@echo "🧹 Limpiando proyecto y cachés..."
	tuist clean
	rm -rf *.xcworkspace *.xcodeproj

# Ejecutar la suite completa de tests
test:
	@echo "🧪 Ejecutando tests..."
	tuist test