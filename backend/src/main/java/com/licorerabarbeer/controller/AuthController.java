package com.licorerabarbeer.controller;

import com.licorerabarbeer.model.Usuario;
import com.licorerabarbeer.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
@CrossOrigin(origins = "*")
public class AuthController {

    @Autowired
    private UsuarioRepository usuarioRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> loginRequest) {
        String username = loginRequest.get("username");
        String password = loginRequest.get("password");

        Optional<Usuario> usuarioOpt = usuarioRepository.findByUsername(username);
        
        if (usuarioOpt.isPresent() && passwordEncoder.matches(password, usuarioOpt.get().getPassword())) {
            Usuario usuario = usuarioOpt.get();
            Map<String, Object> response = new HashMap<>();
            response.put("message", "Login exitoso");
            response.put("user", Map.of(
                "id", usuario.getId(),
                "username", usuario.getUsername(),
                "nombre", usuario.getNombre(),
                "rol", usuario.getRol()
            ));
            return ResponseEntity.ok(response);
        }

        Map<String, String> response = new HashMap<>();
        response.put("error", "Credenciales inválidas");
        return ResponseEntity.badRequest().body(response);
    }

    @PostMapping("/register")
    public ResponseEntity<?> registerUser(@RequestBody Map<String, String> registerRequest) {
        String username = registerRequest.get("username");
        String password = registerRequest.get("password");
        String nombre = registerRequest.get("nombre");
        String email = registerRequest.get("email");

        if (usuarioRepository.existsByUsername(username)) {
            Map<String, String> response = new HashMap<>();
            response.put("error", "El usuario ya está registrado");
            return ResponseEntity.badRequest().body(response);
        }

        Usuario usuario = new Usuario();
        usuario.setNombre(nombre != null ? nombre : username);
        usuario.setUsername(username);
        usuario.setEmail(email != null ? email : username + "@local.com");
        usuario.setPassword(passwordEncoder.encode(password));
        
        // Si el username es "Admin", asignar rol de ADMIN
        usuario.setRol(username.equals("Admin") ? "ADMIN" : "CLIENTE");

        usuarioRepository.save(usuario);

        Map<String, String> response = new HashMap<>();
        response.put("message", "Usuario registrado exitosamente");
        return ResponseEntity.ok(response);
    }
}
