import { render, screen } from '@testing-library/react-native';

import { BlurView } from '..';

it(`renders a native blur view`, async () => {
  await render(<BlurView tint="light" intensity={0.65} testID="blur" />);
  const view = await screen.findByTestId('blur');
  expect(view).toBeDefined();
  expect(screen.toJSON()).toMatchSnapshot();
}, 10000);

it(`passes radius styles to the native blur view`, async () => {
  await render(
    <BlurView
      tint="light"
      intensity={80}
      testID="blur"
      style={{
        width: 100,
        height: 100,
        borderRadius: 24,
        borderTopLeftRadius: 8,
        borderCurve: 'continuous',
        shadowOpacity: 0.2,
      }}
    />
  );

  const view = await screen.findByTestId('blur');
  expect(view).toBeDefined();
  expect(screen.toJSON()).toMatchSnapshot();
});

function nativeBlurViewProps(node: ReturnType<typeof screen.toJSON>): Record<string, unknown> {
  const nodes = Array.isArray(node) ? node : node ? [node] : [];
  for (const child of nodes) {
    if (typeof child === 'string') {
      continue;
    }
    if (child.props && 'blurReductionFactor' in child.props) {
      return child.props;
    }
    const found = nativeBlurViewProps(child.children as ReturnType<typeof screen.toJSON>);
    if (Object.keys(found).length > 0) {
      return found;
    }
  }
  return {};
}

it(`keeps downscaleSnapshot off on the native blur view by default`, async () => {
  await render(<BlurView tint="light" intensity={80} />);
  expect(nativeBlurViewProps(screen.toJSON()).downscaleSnapshot).toBe(false);
});

it(`passes downscaleSnapshot to the native blur view`, async () => {
  await render(<BlurView tint="light" intensity={80} downscaleSnapshot />);
  expect(nativeBlurViewProps(screen.toJSON()).downscaleSnapshot).toBe(true);
});
