import React from 'react';

const CustomGreeting = ({ name, greeting = "Hello", punctuation = "!" }) => {
  return (
    <div>
      <h1>{greeting}, {name}{punctuation}</h1>
    </div>
  );
};

export default CustomGreeting;