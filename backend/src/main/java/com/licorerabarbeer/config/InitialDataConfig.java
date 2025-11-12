package com.licorerabarbeer.config;

import com.licorerabarbeer.model.Categoria;
import com.licorerabarbeer.model.Usuario;
import com.licorerabarbeer.model.Producto;
import com.licorerabarbeer.repository.CategoriaRepository;
import com.licorerabarbeer.repository.UsuarioRepository;
import com.licorerabarbeer.repository.ProductoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class InitialDataConfig {

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Bean
    CommandLineRunner initDatabase(UsuarioRepository usuarioRepository, CategoriaRepository categoriaRepository, ProductoRepository productoRepository) {
        return args -> {
            // Crear categorías si no existen
            if (categoriaRepository.count() == 0) {
                String[][] categorias = {
                    {"Cervezas", "Variedad de cervezas nacionales e importadas"},
                    {"Licores", "Licores de alta calidad"},
                    {"Vinos", "Vinos tintos, blancos y espumosos"},
                    {"Whisky", "Whisky nacional e importado"},
                    {"Ron", "Ron de diferentes marcas y añejos"},
                    {"Vodka", "Vodka premium"},
                    {"Tequila", "Tequila 100% agave"},
                    {"Aperitivos", "Aperitivos y digestivos"}
                };
                
                for (String[] cat : categorias) {
                    Categoria categoria = new Categoria();
                    categoria.setNombre(cat[0]);
                    categoria.setDescripcion(cat[1]);
                    categoria.setActiva(true);
                    categoriaRepository.save(categoria);
                }
                System.out.println("Categorías creadas: " + categorias.length);
            }

            // Crear productos de ejemplo si no existen
            if (productoRepository.count() == 0) {
                System.out.println("Insertando productos iniciales...");

                java.util.Map<String, Categoria> catMap = new java.util.HashMap<>();
                for (Categoria c : categoriaRepository.findAll()) {
                    catMap.put(c.getNombre(), c);
                }

                Producto[] productos = new Producto[] {
                    crearProducto("Corona Mega 1200ml", "Cerveza mexicana tamano familiar", 12000.00, 50, 10, catMap.get("Cervezas")),
                    crearProducto("BBC Chapinero 330ml", "Cerveza artesanal colombiana tipo Porter", 6500.00, 40, 10, catMap.get("Cervezas")),
                    crearProducto("Poker Roja 350ml", "Cerveza colombiana tradicional roja", 2800.00, 100, 20, catMap.get("Cervezas")),
                    crearProducto("Gin Tanqueray 750ml", "Gin ingles premium", 95000.00, 20, 5, catMap.get("Licores")),
                    crearProducto("Triple Sec 750ml", "Licor de naranja para cocteles", 45000.00, 18, 5, catMap.get("Licores")),
                    crearProducto("Champagne Moet Chandon 750ml", "Champagne frances premium", 280000.00, 8, 2, catMap.get("Vinos")),
                    crearProducto("Glenfiddich 12 anos 750ml", "Whisky escoces single malt", 220000.00, 10, 3, catMap.get("Whisky")),
                    crearProducto("Ron Diplomatico Reserva Exclusiva 750ml", "Ron venezolano ultra premium", 180000.00, 15, 5, catMap.get("Ron")),
                    crearProducto("Vodka Skyy 750ml", "Vodka americano premium", 50000.00, 25, 8, catMap.get("Vodka")),
                    crearProducto("Tequila Olmeca Reposado 750ml", "Tequila mexicano 100% agave reposado", 85000.00, 20, 5, catMap.get("Tequila"))
                };

                for (Producto p : productos) {
                    if (p.getCategoria() != null) {
                        productoRepository.save(p);
                    } else {
                        System.out.println("Categoria no encontrada para producto: " + p.getNombre());
                    }
                }
                System.out.println("Productos iniciales insertados: " + productoRepository.count());
            }
            
            // Crear usuario administrador si no existe
            if (!usuarioRepository.existsByUsername("Admin")) {
                Usuario adminUser = new Usuario();
                adminUser.setNombre("Administrador");
                adminUser.setUsername("Admin");
                adminUser.setPassword(passwordEncoder.encode("Sencho524**"));
                adminUser.setRol("ADMIN");
                adminUser.setActivo(true);
                usuarioRepository.save(adminUser);
                System.out.println("Usuario administrador creado");
            }
        };
    }

    private Producto crearProducto(String nombre, String descripcion, double precio, int stock, int stockMinimo, Categoria categoria) {
        Producto p = new Producto();
        p.setNombre(nombre);
        p.setDescripcion(descripcion);
        p.setPrecio(java.math.BigDecimal.valueOf(precio));
        p.setStock(stock);
        p.setStockMinimo(stockMinimo);
        p.setCategoria(categoria);
        p.setActivo(true);
        return p;
    }
}