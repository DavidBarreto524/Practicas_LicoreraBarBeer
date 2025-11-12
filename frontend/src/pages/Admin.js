import React, { useState } from 'react';
import { Container, Alert, Form, Button } from 'react-bootstrap';
import axios from 'axios';

const Admin = () => {
  const [form, setForm] = useState({
    nombre: '',
    precio: '',
    categoria: '',
    stock: '',
    activo: true
  });
  const [mensaje, setMensaje] = useState('');
  const [error, setError] = useState('');

  const handleChange = (e) => {
    const { name, value, type, checked } = e.target;
    setForm(prev => ({
      ...prev,
      [name]: type === 'checkbox' ? checked : value
    }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setMensaje('');
    setError('');
    try {
      const producto = {
        nombre: form.nombre,
        precio: parseFloat(form.precio),
        stock: parseInt(form.stock),
        activo: form.activo,
        categoria: { id: parseInt(form.categoria) }
      };
      await axios.post('http://localhost:8080/api/productos', producto);
      setMensaje('Producto agregado correctamente');
      setForm({ nombre: '', precio: '', categoria: '', stock: '', activo: true });
    } catch (err) {
      setError('Error al agregar el producto');
    }
  };

  return (
    <Container>
      <h2 className="mb-4">Panel Administrativo</h2>
      <Form onSubmit={handleSubmit} style={{ maxWidth: 400 }}>
        <Form.Group className="mb-3">
          <Form.Label>Nombre</Form.Label>
          <Form.Control name="nombre" value={form.nombre} onChange={handleChange} required />
        </Form.Group>
        <Form.Group className="mb-3">
          <Form.Label>Precio</Form.Label>
          <Form.Control name="precio" type="number" step="0.01" value={form.precio} onChange={handleChange} required />
        </Form.Group>
        <Form.Group className="mb-3">
          <Form.Label>Categoría (ID)</Form.Label>
          <Form.Control name="categoria" type="number" value={form.categoria} onChange={handleChange} required />
        </Form.Group>
        <Form.Group className="mb-3">
          <Form.Label>Stock</Form.Label>
          <Form.Control name="stock" type="number" value={form.stock} onChange={handleChange} required />
        </Form.Group>
        <Form.Group className="mb-3">
          <Form.Check name="activo" type="checkbox" label="Activo" checked={form.activo} onChange={handleChange} />
        </Form.Group>
        <Button type="submit">Agregar producto</Button>
      </Form>
      {mensaje && <Alert variant="success" className="mt-3">{mensaje}</Alert>}
      {error && <Alert variant="danger" className="mt-3">{error}</Alert>}
    </Container>
  );
};

export default Admin;

