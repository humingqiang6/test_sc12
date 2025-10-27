import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title correctly', () => {
    const title = 'Test Title';
    render(<SampleComponent title={title}>Content</SampleComponent>);
    
    const titleElement = screen.getByText(title);
    expect(titleElement).toBeInTheDocument();
  });

  test('renders children content correctly', () => {
    const children = 'Test Children Content';
    render(<SampleComponent title="Test">{children}</SampleComponent>);
    
    const childrenElement = screen.getByText(children);
    expect(childrenElement).toBeInTheDocument();
  });

  test('has correct CSS class on container', () => {
    render(<SampleComponent title="Test">Content</SampleComponent>);
    
    const containerElement = screen.getByText('Test').parentElement;
    expect(containerElement).toHaveClass('sample-component');
  });

  test('renders without crashing with no children', () => {
    const { container } = render(<SampleComponent title="Test" />);
    
    expect(container).toBeInTheDocument();
  });
});