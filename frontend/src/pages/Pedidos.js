import React from 'react';
import { Container, Alert } from 'react-bootstrap';

const Pedidos = () => {
  return (
    <Container>
      <h2 className="mb-4">Mis Pedidos</h2>
      <Alert variant="info">
        Esta funcionalidad estará disponible próximamente. Aquí podrás ver el historial de tus pedidos.
      </Alert>
    </Container>
  );
};

export default Pedidos;

