import React from 'react';
import { Container, Row, Col, Card } from 'react-bootstrap';
import { Link } from 'react-router-dom';
import './Home.css';

const Home = () => {
  return (
    <Container>
      <Row className="mb-5">
        <Col>
          <div className="hero-section">
            <h1 className="display-4">Bienvenido a Licorera Bar Beer</h1>
            <p className="lead">
              Consulta nuestra carta de productos y realiza tus pedidos de forma rápida y sencilla
            </p>
          </div>
        </Col>
      </Row>
      
      <Row>
        <Col md={4} className="mb-4">
          <Card className="feature-card">
            <Card.Body>
              <Card.Title>🍺 Carta Digital</Card.Title>
              <Card.Text>
                Explora nuestra amplia variedad de productos disponibles en tiempo real
              </Card.Text>
              <Link to="/carta" className="btn btn-primary">
                Ver Carta
              </Link>
            </Card.Body>
          </Card>
        </Col>
        
        <Col md={4} className="mb-4">
          <Card className="feature-card">
            <Card.Body>
              <Card.Title>🛒 Realizar Pedido</Card.Title>
              <Card.Text>
                Realiza tus pedidos directamente desde tu dispositivo móvil
              </Card.Text>
              <Link to="/carta" className="btn btn-primary">
                Hacer Pedido
              </Link>
            </Card.Body>
          </Card>
        </Col>
        
        <Col md={4} className="mb-4">
          <Card className="feature-card">
            <Card.Body>
              <Card.Title>📦 Mis Pedidos</Card.Title>
              <Card.Text>
                Consulta el estado de tus pedidos y el historial de compras
              </Card.Text>
              <Link to="/pedidos" className="btn btn-primary">
                Ver Pedidos
              </Link>
            </Card.Body>
          </Card>
        </Col>
      </Row>
    </Container>
  );
};

export default Home;

