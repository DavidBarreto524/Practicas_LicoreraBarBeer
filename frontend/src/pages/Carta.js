import React, { useState, useEffect } from 'react';
import { Container, Row, Col, Card, Spinner, Alert, Button, Badge, Offcanvas } from 'react-bootstrap';
import axios from 'axios';
import './Carta.css';

const Carta = () => {
  const [productos, setProductos] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [cart, setCart] = useState([]);
  const [showCart, setShowCart] = useState(false);

  useEffect(() => {
    cargarProductos();
  }, []);

  const cargarProductos = async () => {
    try {
      setLoading(true);
      const response = await axios.get('http://localhost:8080/api/productos/disponibles');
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

  if (loading) {
    return (
      <Container className="text-center py-5">
        <Spinner animation="border" role="status">
          <span className="visually-hidden">Cargando...</span>
        </Spinner>
      </Container>
    );
  }

  if (error) {
    return (
      <Container>
        <Alert variant="danger">{error}</Alert>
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
                <Button variant="success" className="w-100">
                  Proceder al Pago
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

