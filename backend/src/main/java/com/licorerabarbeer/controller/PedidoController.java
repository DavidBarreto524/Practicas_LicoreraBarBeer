package com.licorerabarbeer.controller;

import com.licorerabarbeer.model.Pedido;
import com.licorerabarbeer.model.DetallePedido;
import com.licorerabarbeer.model.Producto;
import com.licorerabarbeer.model.Usuario;
import com.licorerabarbeer.repository.PedidoRepository;
import com.licorerabarbeer.repository.ProductoRepository;
import com.licorerabarbeer.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.HashMap;
import org.springframework.transaction.annotation.Transactional;

@RestController
@RequestMapping("/api/pedidos")
@CrossOrigin(origins = "*")
public class PedidoController {
    
    @Autowired
    private PedidoRepository pedidoRepository;
    
    @Autowired
    private ProductoRepository productoRepository;
    
    @Autowired
    private UsuarioRepository usuarioRepository;
    
    @GetMapping
    public ResponseEntity<List<Pedido>> obtenerTodosPedidos() {
        List<Pedido> pedidos = pedidoRepository.findAll();
        return ResponseEntity.ok(pedidos);
    }
    
    @GetMapping("/{id}")
    public ResponseEntity<Pedido> obtenerPedidoPorId(@PathVariable Long id) {
        Optional<Pedido> pedido = pedidoRepository.findById(id);
        return pedido.map(ResponseEntity::ok)
                    .orElse(ResponseEntity.notFound().build());
    }
    
    @GetMapping("/usuario/{usuarioId}")
    @Transactional(readOnly = true)
    public ResponseEntity<?> obtenerPedidosPorUsuario(@PathVariable Long usuarioId) {
        System.out.println("=== INICIO obtenerPedidosPorUsuario ===");
        System.out.println("Usuario ID: " + usuarioId);
        try {
            List<Pedido> pedidos = pedidoRepository.findByUsuarioId(usuarioId);
            System.out.println("Pedidos encontrados: " + pedidos.size());
            
            // Crear una respuesta simplificada para evitar problemas de serialización
            List<Map<String, Object>> pedidosResponse = new java.util.ArrayList<>();
            
            for (Pedido pedido : pedidos) {
                Map<String, Object> pedidoMap = new HashMap<>();
                pedidoMap.put("id", pedido.getId());
                pedidoMap.put("estado", pedido.getEstado());
                pedidoMap.put("total", pedido.getTotal());
                pedidoMap.put("fechaCreacion", pedido.getFechaCreacion() != null ? pedido.getFechaCreacion().toString() : null);
                pedidoMap.put("direccionEntrega", pedido.getDireccionEntrega());
                pedidoMap.put("telefono", pedido.getTelefono());
                pedidoMap.put("notas", pedido.getNotas());
                
                // Cargar detalles si existen
                if (pedido.getDetalles() != null && !pedido.getDetalles().isEmpty()) {
                    List<Map<String, Object>> detallesList = new java.util.ArrayList<>();
                    for (DetallePedido detalle : pedido.getDetalles()) {
                        Map<String, Object> detalleMap = new HashMap<>();
                        detalleMap.put("cantidad", detalle.getCantidad());
                        detalleMap.put("precioUnitario", detalle.getPrecioUnitario());
                        detalleMap.put("subtotal", detalle.getSubtotal());
                        
                        if (detalle.getProducto() != null) {
                            Map<String, Object> productoMap = new HashMap<>();
                            productoMap.put("id", detalle.getProducto().getId());
                            productoMap.put("nombre", detalle.getProducto().getNombre());
                            detalleMap.put("producto", productoMap);
                        }
                        
                        detallesList.add(detalleMap);
                    }
                    pedidoMap.put("detalles", detallesList);
                } else {
                    pedidoMap.put("detalles", new java.util.ArrayList<>());
                }
                
                pedidosResponse.add(pedidoMap);
            }
            
            System.out.println("=== FIN obtenerPedidosPorUsuario ===");
            return ResponseEntity.ok(pedidosResponse);
        } catch (Exception e) {
            System.out.println("=== ERROR en obtenerPedidosPorUsuario ===");
            System.out.println("Mensaje: " + e.getMessage());
            System.out.println("Causa: " + (e.getCause() != null ? e.getCause().getMessage() : "null"));
            e.printStackTrace();
            return ResponseEntity.internalServerError().body("Error al obtener pedidos: " + e.getMessage());
        }
    }
    
    @PostMapping
    @Transactional
    public ResponseEntity<?> crearPedido(@RequestBody Pedido pedido) {
        System.out.println("=== INICIO crearPedido ===");
        try {
            System.out.println("Pedido recibido - Usuario ID: " + (pedido.getUsuario() != null ? pedido.getUsuario().getId() : "null"));
            System.out.println("Total: " + pedido.getTotal());
            System.out.println("Número de detalles: " + (pedido.getDetalles() != null ? pedido.getDetalles().size() : 0));
            
            // Validar que el pedido tenga usuario
            if (pedido.getUsuario() == null || pedido.getUsuario().getId() == null) {
                System.out.println("ERROR: Usuario no válido");
                return ResponseEntity.badRequest().body("El pedido debe tener un usuario asociado");
            }
            
            // Cargar el usuario desde la base de datos
            System.out.println("Buscando usuario con ID: " + pedido.getUsuario().getId());
            Optional<Usuario> usuarioOpt = usuarioRepository.findById(pedido.getUsuario().getId());
            if (!usuarioOpt.isPresent()) {
                System.out.println("ERROR: Usuario no encontrado");
                return ResponseEntity.badRequest().body("Usuario no encontrado");
            }
            pedido.setUsuario(usuarioOpt.get());
            System.out.println("Usuario encontrado: " + usuarioOpt.get().getNombre());
            
            // Validar que el pedido tenga detalles
            if (pedido.getDetalles() == null || pedido.getDetalles().isEmpty()) {
                System.out.println("ERROR: No hay detalles");
                return ResponseEntity.badRequest().body("El pedido debe tener al menos un detalle");
            }
            
            // Establecer la relación bidireccional entre pedido y detalles
            // y cargar los productos desde la base de datos
            System.out.println("Procesando " + pedido.getDetalles().size() + " detalles...");
            for (DetallePedido detalle : pedido.getDetalles()) {
                // Establecer la referencia al pedido
                detalle.setPedido(pedido);
                
                // Validar que el detalle tenga producto
                if (detalle.getProducto() == null || detalle.getProducto().getId() == null) {
                    System.out.println("ERROR: Detalle sin producto");
                    return ResponseEntity.badRequest().body("Cada detalle debe tener un producto asociado");
                }
                
                Long productoId = detalle.getProducto().getId();
                System.out.println("Buscando producto con ID: " + productoId);
                
                // Cargar el producto desde la base de datos
                Optional<Producto> productoOpt = productoRepository.findById(productoId);
                if (!productoOpt.isPresent()) {
                    System.out.println("ERROR: Producto " + productoId + " no encontrado");
                    return ResponseEntity.badRequest().body("Producto con ID " + productoId + " no encontrado");
                }
                detalle.setProducto(productoOpt.get());
                System.out.println("Producto encontrado: " + productoOpt.get().getNombre());
                
                // Validar que la cantidad sea mayor a 0
                if (detalle.getCantidad() == null || detalle.getCantidad() <= 0) {
                    System.out.println("ERROR: Cantidad inválida");
                    return ResponseEntity.badRequest().body("La cantidad debe ser mayor a 0");
                }
            }
            
            System.out.println("Guardando pedido en la base de datos...");
            // Guardar el pedido
            Pedido nuevoPedido = pedidoRepository.save(pedido);
            System.out.println("Pedido guardado con ID: " + nuevoPedido.getId());
            
            // Crear una respuesta simple para evitar problemas de serialización
            // No recargamos para evitar problemas con relaciones lazy
            System.out.println("=== FIN crearPedido (éxito) ===");
            
            // Devolver solo la información básica del pedido para evitar problemas de serialización
            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("id", nuevoPedido.getId());
            respuesta.put("estado", nuevoPedido.getEstado());
            respuesta.put("total", nuevoPedido.getTotal());
            respuesta.put("fechaCreacion", nuevoPedido.getFechaCreacion() != null ? nuevoPedido.getFechaCreacion().toString() : "");
            respuesta.put("message", "Pedido creado exitosamente");
            
            return ResponseEntity.ok(respuesta);
            
        } catch (Exception e) {
            System.out.println("=== ERROR en crearPedido ===");
            System.out.println("Mensaje: " + e.getMessage());
            System.out.println("Causa: " + (e.getCause() != null ? e.getCause().getMessage() : "null"));
            e.printStackTrace();
            return ResponseEntity.internalServerError().body("Error al crear el pedido: " + e.getMessage());
        }
    }
    
    @PutMapping("/{id}/estado")
    public ResponseEntity<Pedido> actualizarEstadoPedido(
            @PathVariable Long id,
            @RequestBody String nuevoEstado) {
        Optional<Pedido> pedidoOpt = pedidoRepository.findById(id);
        if (pedidoOpt.isPresent()) {
            Pedido pedido = pedidoOpt.get();
            pedido.setEstado(nuevoEstado);
            Pedido pedidoActualizado = pedidoRepository.save(pedido);
            return ResponseEntity.ok(pedidoActualizado);
        }
        return ResponseEntity.notFound().build();
    }
}

