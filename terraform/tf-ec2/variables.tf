variable "additional_tags" {
  type = map(string) # key value format expectations
  default = {
    "name" = "value"
  }
}