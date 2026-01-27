import React from 'react';

const SaludoComponent = ({ nombre }) => {
  return (
    <div>
      <h1>Hola, {nombre}!</h1>
      <p>Bienvenido al componente de saludo personalizado.</p>
    </div>
  );
};

export default SaludoComponent;