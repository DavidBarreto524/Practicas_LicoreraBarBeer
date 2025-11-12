package com.licorerabarbeer.controller;

import com.licorerabarbeer.model.Categoria;
import com.licorerabarbeer.repository.CategoriaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/categorias")
@CrossOrigin(origins = "*")
public class CategoriaController {

    @Autowired
    private CategoriaRepository categoriaRepository;

    @GetMapping
    public ResponseEntity<List<Categoria>> listarActivas() {
        List<Categoria> categorias = categoriaRepository.findByActivaTrue();
        return ResponseEntity.ok(categorias);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Categoria> obtenerPorId(@PathVariable Long id) {
        Optional<Categoria> categoria = categoriaRepository.findById(id);
        return categoria.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Categoria> crear(@RequestBody Categoria categoria) {
        // Idempotencia: si existe por nombre, devolverla
        Optional<Categoria> existente = categoriaRepository.findByNombre(categoria.getNombre());
        if (existente.isPresent()) {
            return ResponseEntity.ok(existente.get());
        }
        if (categoria.getActiva() == null) categoria.setActiva(true);
        Categoria creada = categoriaRepository.save(categoria);
        return ResponseEntity.ok(creada);
    }
}
