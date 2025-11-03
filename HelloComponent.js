import React from 'react';

const HelloComponent = ({ name = 'World' }) => {
  return (
    <div>
      <h1>Hello, {name}!</h1>
      <p>Welcome to our React application.</p>
    </div>
  );
};

export default HelloComponent;