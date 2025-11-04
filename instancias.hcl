# Lista de instancias
variable "instancias" {
  description = "Definición de múltiples instancias"
  type = list(object({
    nombre      = string
    tipo        = string
    ubicacion   = string
    estado      = string
  }))
  default = [
    {
      nombre    = "instancia-1"
      tipo      = "t2.micro"
      ubicacion = "us-east-1a"
      estado    = "activo"
    },
    {
      nombre    = "instancia-2"
      tipo      = "t2.small"
      ubicacion = "us-west-2b"
      estado    = "inactivo"
    },
    {
      nombre    = "instancia-3"
      tipo      = "t3.medium"
      ubicacion = "eu-central-1c"
      estado    = "activo"
    }
  ]
}