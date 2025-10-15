class Estudiante < ApplicationRecord

  # 1. Validar que los campos no estén vacíos
  validates :nombres, :apellidos, :carrera, :carnet, :fecha_de_nacimiento, :edad, :celular, presence: true

  # 2. Validar que el campo celular solo contenga números enteros
  validates :celular, numericality: { only_integer: true }

  # Opcional pero recomendado: Validar edad como número entero
  validates :edad, numericality: { only_integer: true }
end
