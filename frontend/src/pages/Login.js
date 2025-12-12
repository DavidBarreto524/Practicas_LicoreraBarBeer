import React, { useState } from 'react';
import { Container, Form, Button, Alert } from 'react-bootstrap';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import './Login.css';

const Login = () => {
  const [credentials, setCredentials] = useState({ username: '', password: '', nombre: '' });
  const [error, setError] = useState('');
  const [isRegister, setIsRegister] = useState(false);
  const navigate = useNavigate();
  const { login, register } = useAuth();

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError('');
    try {
      let success;
      if (isRegister) {
        success = await register(credentials);
        if (success) {
          setError('Usuario registrado exitosamente. Ahora puedes iniciar sesión.');
          setIsRegister(false);
          setCredentials({ username: '', password: '', nombre: '' });
          return;
        } else {
          setError('Error al registrar usuario. Intente nuevamente.');
        }
      } else {
        success = await login(credentials);
        if (success) {
          navigate('/');
        } else {
          setError('Usuario o contraseña incorrectos');
        }
      }
    } catch (err) {
      setError('Error al procesar la solicitud. Por favor, intente nuevamente.');
    }
  };

  const handleChange = (e) => {
    const { name, value } = e.target;
    setCredentials(prev => ({
      ...prev,
      [name]: value
    }));
  };

  return (
    <Container className="vh-100 d-flex align-items-center justify-content-center">
      <div className="login-container p-4 rounded shadow" style={{ maxWidth: '400px', width: '100%' }}>
        <h2 className="text-center mb-4">LICORERA BAR BEER</h2>
        {error && <Alert variant="danger">{error}</Alert>}
        <Form onSubmit={handleSubmit}>
          {isRegister && (
            <Form.Group className="mb-3">
              <Form.Label>Nombre (Opcional)</Form.Label>
              <Form.Control
                type="text"
                name="nombre"
                value={credentials.nombre}
                onChange={handleChange}
                placeholder="Ingrese su nombre"
              />
            </Form.Group>
          )}
          <Form.Group className="mb-3">
            <Form.Label>{isRegister ? 'Número de Celular' : 'Usuario'}</Form.Label>
            <Form.Control
              type="text"
              name="username"
              value={credentials.username}
              onChange={handleChange}
              required
              placeholder={isRegister ? 'Ingrese su número de celular' : 'Ingrese su usuario'}
            />
          </Form.Group>

          <Form.Group className="mb-3">
            <Form.Label>Contraseña</Form.Label>
            <Form.Control
              type="password"
              name="password"
              value={credentials.password}
              onChange={handleChange}
              required
              placeholder="Ingrese su contraseña"
            />
          </Form.Group>

          <Button variant="primary" type="submit" className="w-100 mb-3">
            {isRegister ? 'Registrarse' : 'Iniciar Sesión'}
          </Button>
          <Button variant="link" onClick={() => { setIsRegister(!isRegister); setError(''); setCredentials({ username: '', password: '', nombre: '' }); }} className="w-100">
            {isRegister ? '¿Ya tienes cuenta? Inicia Sesión' : '¿No tienes cuenta? Regístrate'}
          </Button>
        </Form>
      </div>
    </Container>
  );
};

export default Login;