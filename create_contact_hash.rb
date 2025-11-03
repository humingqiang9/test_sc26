#!/usr/bin/env ruby

# Create a hash with contact information
contact_info = {
  name: "Juan Pérez",
  email: "juan.perez@example.com",
  phone: "+1-555-123-4567",
  address: {
    street: "Calle Principal 123",
    city: "Ciudad Ejemplo",
    country: "País Ejemplo",
    postal_code: "12345"
  },
  social_media: {
    twitter: "@juanperez",
    linkedin: "juan-perez-professional"
  },
  notes: "Cliente importante"
}

# Generate a random filename
random_filename = "contact_#{rand(1000..9999)}.rb"

# Save the hash to the file
File.open(random_filename, 'w') do |file|
  file.write("contact_info = ")
  file.write(contact_info.to_s)
end

puts "Hash de contacto guardado en: #{random_filename}"
puts "Contenido del hash:"
puts contact_info