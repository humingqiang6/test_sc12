import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import Button from './Button';

describe('Button', () => {
  test('renders with the provided label', () => {
    render(<Button label="Click me" />);
    const buttonElement = screen.getByText(/Click me/i);
    expect(buttonElement).toBeInTheDocument();
  });

  test('calls onClick when clicked', () => {
    const handleClick = jest.fn();
    render(<Button label="Click me" onClick={handleClick} />);
    const buttonElement = screen.getByText(/Click me/i);
    fireEvent.click(buttonElement);
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('applies custom className when provided', () => {
    render(<Button label="Click me" className="custom-button" />);
    const buttonElement = screen.getByText(/Click me/i);
    expect(buttonElement).toHaveClass('custom-button');
  });

  test('disables the button when disabled prop is true', () => {
    render(<Button label="Click me" disabled={true} />);
    const buttonElement = screen.getByText(/Click me/i);
    expect(buttonElement).toBeDisabled();
  });
});
