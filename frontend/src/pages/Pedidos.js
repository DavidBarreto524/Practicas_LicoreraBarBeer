import React, { useState, useEffect, useCallback } from 'react';
import { Container, Alert, Spinner, Card, Table, Badge } from 'react-bootstrap';
import axios from 'axios';
import { useAuth } from '../context/AuthContext';

const Pedidos = () => {
  const [pedidos, setPedidos] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const { user } = useAuth();

  const cargarPedidos = useCallback(async () => {
    if (!user || !user.id) {
      setError('Usuario no válido');
      setLoading(false);
      return;
    }

    try {
      setLoading(true);
      setError(null);
      
      // Configurar timeout de 30 segundos
      const axiosConfig = {
        timeout: 30000,
        headers: {
          'Content-Type': 'application/json'
        }
      };
      
      console.log('Cargando pedidos para usuario:', user.id);
      const response = await axios.get(`/api/pedidos/usuario/${user.id}`, axiosConfig);
      console.log('Pedidos recibidos:', response.data);
      setPedidos(response.data || []);
    } catch (err) {
      console.error('Error al cargar pedidos:', err);
      console.error('Error completo:', err.response?.data);
      console.error('Error code:', err.code);
      console.error('Error message:', err.message);
      
      let errorMessage = 'Error al cargar los pedidos. Por favor, intenta nuevamente.';
      
      if (err.code === 'ECONNABORTED' || err.message?.includes('timeout')) {
        errorMessage = 'El servidor tardó demasiado en responder. Por favor, verifica que el backend esté corriendo.';
      } else if (err.response?.data) {
        if (typeof err.response.data === 'string') {
          errorMessage = err.response.data;
        } else if (err.response.data.message) {
          errorMessage = err.response.data.message;
        }
      } else if (err.message) {
        errorMessage = err.message;
      }
      
      setError(errorMessage);
    } finally {
      setLoading(false);
    }
  }, [user]);

  useEffect(() => {
    if (user && user.id) {
      cargarPedidos();
    }
  }, [user, cargarPedidos]);

  const getEstadoBadge = (estado) => {
    const variants = {
      'PENDIENTE': 'warning',
      'EN_PROCESO': 'info',
      'COMPLETADO': 'success',
      'CANCELADO': 'danger'
    };
    return <Badge bg={variants[estado] || 'secondary'}>{estado}</Badge>;
  };

  const formatearFecha = (fecha) => {
    if (!fecha) return 'N/A';
    const date = new Date(fecha);
    return date.toLocaleString('es-ES');
  };

  if (loading) {
    return (
      <Container className="text-center py-5">
        <Spinner animation="border" role="status">
          <span className="visually-hidden">Cargando...</span>
        </Spinner>
      </Container>
    );
  }

  return (
    <Container className="py-4">
      <div className="d-flex justify-content-between align-items-center mb-4">
        <h2>Mis Pedidos</h2>
        <button className="btn btn-primary" onClick={cargarPedidos}>
          Actualizar
        </button>
      </div>

      {error && <Alert variant="danger">{error}</Alert>}

      {pedidos.length === 0 ? (
        <Alert variant="info">
          No tienes pedidos registrados. ¡Agrega productos al carrito y realiza tu primer pedido!
        </Alert>
      ) : (
        <div>
          {pedidos.map((pedido) => (
            <Card key={pedido.id} className="mb-4">
              <Card.Header className="d-flex justify-content-between align-items-center">
                <div>
                  <strong>Pedido #{pedido.id}</strong>
                  <span className="ms-3">{getEstadoBadge(pedido.estado)}</span>
                </div>
                <div>
                  <strong>Total: ${pedido.total?.toLocaleString() || '0'}</strong>
                </div>
              </Card.Header>
              <Card.Body>
                <div className="mb-3">
                  <small className="text-muted">
                    <strong>Fecha:</strong> {formatearFecha(pedido.fechaCreacion)}
                  </small>
                </div>
                
                {pedido.detalles && pedido.detalles.length > 0 ? (
                  <Table striped bordered hover size="sm">
                    <thead>
                      <tr>
                        <th>Producto</th>
                        <th>Cantidad</th>
                        <th>Precio Unitario</th>
                        <th>Subtotal</th>
                      </tr>
                    </thead>
                    <tbody>
                      {pedido.detalles.map((detalle, index) => (
                        <tr key={index}>
                          <td>{detalle.producto?.nombre || 'N/A'}</td>
                          <td>{detalle.cantidad}</td>
                          <td>${detalle.precioUnitario?.toLocaleString() || '0'}</td>
                          <td>${detalle.subtotal?.toLocaleString() || '0'}</td>
                        </tr>
                      ))}
                    </tbody>
                  </Table>
                ) : (
                  <Alert variant="warning">No hay detalles disponibles para este pedido.</Alert>
                )}

                {pedido.direccionEntrega && (
                  <div className="mt-2">
                    <small><strong>Dirección:</strong> {pedido.direccionEntrega}</small>
                  </div>
                )}
                {pedido.telefono && (
                  <div>
                    <small><strong>Teléfono:</strong> {pedido.telefono}</small>
                  </div>
                )}
                {pedido.notas && (
                  <div>
                    <small><strong>Notas:</strong> {pedido.notas}</small>
                  </div>
                )}
              </Card.Body>
            </Card>
          ))}
        </div>
      )}
    </Container>
  );
};

export default Pedidos;

