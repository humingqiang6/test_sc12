import { render, screen } from '@testing-library/react';
import HelloWorld from './HelloWorld';

describe('HelloWorld Component', () => {
  test('renders default greeting', () => {
    render(<HelloWorld />);
    const headingElement = screen.getByRole('heading', { name: /hello, world!/i });
    expect(headingElement).toBeInTheDocument();
  });

  test('renders custom greeting', () => {
    render(<HelloWorld name="Jest" />);
    const headingElement = screen.getByRole('heading', { name: /hello, jest!/i });
    expect(headingElement).toBeInTheDocument();
  });

  test('renders with different name prop', () => {
    render(<HelloWorld name="React" />);
    const headingElement = screen.getByRole('heading', { name: /hello, react!/i });
    expect(headingElement).toBeInTheDocument();
  });
});