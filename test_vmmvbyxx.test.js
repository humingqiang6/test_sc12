import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title correctly', () => {
    const title = 'Test Title';
    render(<SampleComponent title={title} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
  });

  test('renders children correctly', () => {
    const children = 'Test Children';
    render(<SampleComponent title="Test"> {children}</SampleComponent>);
    
    expect(screen.getByText(children)).toBeInTheDocument();
  });

  test('has correct class name', () => {
    render(<SampleComponent title="Test Title" />);
    
    const component = screen.getByRole('generic', { hidden: true }); // div element
    expect(component).toHaveClass('sample-component');
  });
});