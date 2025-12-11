import React, { useState, useEffect } from 'react';
import { Container, Row, Col, Card, Spinner, Alert, Button, Badge, Offcanvas } from 'react-bootstrap';
import { useNavigate } from 'react-router-dom';
import axios from 'axios';
import { useAuth } from '../context/AuthContext';
import './Carta.css';

const Carta = () => {
  const [productos, setProductos] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [cart, setCart] = useState([]);
  const [showCart, setShowCart] = useState(false);
  const [processingOrder, setProcessingOrder] = useState(false);
  const [successMessage, setSuccessMessage] = useState('');
  const { user } = useAuth();
  const navigate = useNavigate();

  useEffect(() => {
    cargarProductos();
  }, []);

  const cargarProductos = async () => {
    try {
      setLoading(true);
      const response = await axios.get('/api/productos/disponibles');
      setProductos(response.data);
      setError(null);
    } catch (err) {
      setError('Error al cargar los productos. Por favor, intenta nuevamente.');
      console.error('Error:', err);
    } finally {
      setLoading(false);
    }
  };

  const addToCart = (producto) => {
    setCart(currentCart => {
      const existingItem = currentCart.find(item => item.id === producto.id);
      if (existingItem) {
        if (existingItem.cantidad + 1 <= producto.stock) {
          return currentCart.map(item =>
            item.id === producto.id
              ? { ...item, cantidad: item.cantidad + 1 }
              : item
          );
        }
        return currentCart;
      }
      return [...currentCart, { ...producto, cantidad: 1 }];
    });
  };

  const removeFromCart = (productoId) => {
    setCart(currentCart => currentCart.filter(item => item.id !== productoId));
  };

  const updateQuantity = (productoId, newQuantity) => {
    setCart(currentCart =>
      currentCart.map(item => {
        if (item.id === productoId) {
          const producto = productos.find(p => p.id === productoId);
          if (newQuantity <= producto.stock && newQuantity > 0) {
            return { ...item, cantidad: newQuantity };
          }
          return item;
        }
        return item;
      })
    );
  };

  const getCartTotal = () => {
    return cart.reduce((total, item) => total + (item.precio * item.cantidad), 0);
  };

  const crearPedido = async () => {
    if (cart.length === 0) {
      setError('El carrito está vacío');
      return;
    }

    if (!user || !user.id) {
      setError('Debes estar autenticado para realizar un pedido');
      return;
    }

    setProcessingOrder(true);
    setError(null);
    setSuccessMessage('');

    try {
      // Validar que el usuario tenga ID
      if (!user || !user.id) {
        setError('Usuario no válido. Por favor, inicia sesión nuevamente.');
        return;
      }

      // Construir los detalles del pedido
      const detalles = cart.map(item => {
        if (!item.id || !item.cantidad || !item.precio) {
          throw new Error('Producto inválido en el carrito');
        }
        return {
          producto: { id: item.id },
          cantidad: item.cantidad,
          precioUnitario: parseFloat(item.precio),
          subtotal: parseFloat(item.precio) * item.cantidad
        };
      });

      // Calcular el total
      const total = getCartTotal();
      if (total <= 0) {
        setError('El total del pedido debe ser mayor a 0');
        return;
      }

      // Construir el objeto pedido
      const pedido = {
        usuario: { id: user.id },
        estado: 'PENDIENTE',
        total: parseFloat(total.toFixed(2)),
        detalles: detalles
      };

      console.log('Enviando pedido:', JSON.stringify(pedido, null, 2));

      // Configurar timeout de 30 segundos
      const axiosConfig = {
        timeout: 30000, // 30 segundos
        headers: {
          'Content-Type': 'application/json'
        }
      };

      // Enviar el pedido al backend
      const response = await axios.post('/api/pedidos', pedido, axiosConfig);
      
      console.log('Respuesta del servidor:', response.data);
      
      if (response.data && (response.data.id || response.data.message)) {
        setSuccessMessage('¡Pedido realizado exitosamente!');
        setCart([]); // Limpiar el carrito
        setShowCart(false); // Cerrar el carrito
        
        // Redirigir a Mis Pedidos después de 1.5 segundos
        setTimeout(() => {
          navigate('/pedidos');
        }, 1500);
      } else {
        setError('El pedido se creó pero no se recibió confirmación del servidor');
      }
    } catch (err) {
      console.error('Error al crear el pedido:', err);
      console.error('Error completo:', err.response?.data);
      console.error('Error code:', err.code);
      console.error('Error message:', err.message);
      
      // Extraer el mensaje de error del backend
      let errorMessage = 'Error al crear el pedido. Por favor, intenta nuevamente.';
      
      if (err.code === 'ECONNABORTED' || err.message?.includes('timeout')) {
        errorMessage = 'El servidor tardó demasiado en responder. Por favor, verifica que el backend esté corriendo e intenta nuevamente.';
      } else if (err.response?.data) {
        if (typeof err.response.data === 'string') {
          errorMessage = err.response.data;
        } else if (err.response.data.message) {
          errorMessage = err.response.data.message;
        } else if (err.response.data.error) {
          errorMessage = err.response.data.error;
        }
      } else if (err.message) {
        errorMessage = err.message;
      }
      
      setError(errorMessage);
    } finally {
      setProcessingOrder(false);
    }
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
      <div className="d-flex justify-content-between align-items-center mb-3">
        <h2>Carta de Productos</h2>
        <Button variant="primary" onClick={cargarProductos}>Recargar productos</Button>
      </div>
      {error && <Alert variant="danger">{error}</Alert>}
      <Row>
        {productos.length === 0 ? (
          <Col className="text-center">
            <Alert variant="info">No hay productos disponibles.</Alert>
          </Col>
        ) : (
          productos.map(producto => (
            <Col key={producto.id} md={4} className="mb-4">
              <Card>
                <Card.Body>
                  <Card.Title>{producto.nombre}</Card.Title>
                  <Card.Text>
                    Precio: ${producto.precio}<br />
                    Stock: {producto.stock}
                  </Card.Text>
                  <Button variant="success" onClick={() => addToCart(producto)} disabled={producto.stock === 0}>
                    Agregar al carrito
                  </Button>
                </Card.Body>
              </Card>
            </Col>
          ))
        )}
      </Row>
      <div className="d-flex justify-content-between align-items-center mt-4">
        <Button 
          variant="primary" 
          onClick={() => setShowCart(true)}
        >
          🛒 Carrito <Badge bg="secondary">{cart.length}</Badge>
        </Button>
      </div>

      <Offcanvas show={showCart} onHide={() => setShowCart(false)} placement="end">
        <Offcanvas.Header closeButton>
          <Offcanvas.Title>Carrito de Compras</Offcanvas.Title>
        </Offcanvas.Header>
        <Offcanvas.Body>
          {cart.length === 0 ? (
            <Alert variant="info">El carrito está vacío</Alert>
          ) : (
            <>
              {cart.map((item) => (
                <Card key={item.id} className="mb-3">
                  <Card.Body>
                    <Card.Title>{item.nombre}</Card.Title>
                    <div className="d-flex justify-content-between align-items-center">
                      <div>
                        <Button
                          size="sm"
                          variant="outline-primary"
                          onClick={() => updateQuantity(item.id, item.cantidad - 1)}
                        >
                          -
                        </Button>
                        <span className="mx-2">{item.cantidad}</span>
                        <Button
                          size="sm"
                          variant="outline-primary"
                          onClick={() => updateQuantity(item.id, item.cantidad + 1)}
                        >
                          +
                        </Button>
                      </div>
                      <div>
                        <span className="me-2">${(item.precio * item.cantidad).toLocaleString()}</span>
                        <Button
                          variant="danger"
                          size="sm"
                          onClick={() => removeFromCart(item.id)}
                        >
                          ✕
                        </Button>
                      </div>
                    </div>
                  </Card.Body>
                </Card>
              ))}
              <div className="text-end mt-3">
                <h5>Total: ${getCartTotal().toLocaleString()}</h5>
                {successMessage && (
                  <Alert variant="success" className="mb-2">
                    {successMessage}
                  </Alert>
                )}
                {error && (
                  <Alert variant="danger" className="mb-2">
                    {error}
                  </Alert>
                )}
                <Button 
                  variant="success" 
                  className="w-100"
                  onClick={crearPedido}
                  disabled={processingOrder || cart.length === 0}
                >
                  {processingOrder ? 'Procesando...' : 'Pedir'}
                </Button>
              </div>
            </>
          )}
        </Offcanvas.Body>
      </Offcanvas>
    </Container>
  );
};

export default Carta;

